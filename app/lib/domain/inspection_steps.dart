/// 手机入库验机的 15 个固定步骤。
///
/// [detail] 是验机说明的**原文**：照抄需求，不改写、不精简 —— 现场按它一步步操作，
/// 措辞差一点就可能漏掉一个检查点。简写标题只用于列表展示。
library;

/// 一个验机步骤。
class InspectionStep {
  const InspectionStep({
    required this.key,
    required this.title,
    required this.detail,
  });

  /// 稳定的英文键，落库、附件归属、两轮比对都用它。
  final String key;

  /// 简写标题（列表里显示这一行）。
  final String title;

  /// 步骤详情原文（点「详情」才展示）。
  final String detail;
}

/// 单个验机附件的上限。视频直接进库，太大既撑爆同步快照也拖慢备份。
const int maxInspectionFileBytes = 50 * 1024 * 1024;

/// 需要走验机的品类。字典里的「手机」就是它。
const String phoneCategory = '手机';

const List<InspectionStep> inspectionSteps = <InspectionStep>[
  InspectionStep(
    key: 'appearance',
    title: '查外观',
    detail: '看磕碰、划痕、屏幕边框，确认是否和商家描述一致。',
  ),
  InspectionStep(
    key: 'about',
    title: '关于本机',
    detail: '设置 → 通用 → 关于本机：\n\n'
        '· 型号开头：M=零售机，F=官方翻新机，N=官换机，5 开头=权益机，3 开头=演示机。\n\n'
        '· 型号结尾：CH=国行，LL=美版。\n\n'
        '· 核对容量是否和卖家说的一致。\n\n'
        '· 查看电池健康度。\n\n'
        '· 重点检测屏幕是否原装：查看“部件与维修历史”里的显示屏状态；看有没有原彩显示，'
        '检查亮度、色准，以及有没有后压屏、换屏痕迹。\n\n'
        '· 灵动岛特别注意：擦干净后用手电筒正面照，看灵动岛黑边是否均匀、贴合是否规整，'
        '有没有偏移、缝隙或后压痕迹。\n\n'
        '· 前置摄像头特别注意：检查镜头圈是否居中、黑边是否均匀，有没有进灰、水印、斑点或拆装痕迹。',
  ),
  InspectionStep(
    key: 'sound',
    title: '声音与触感',
    detail: '测试听筒和上下扬声器是否正常出声。',
  ),
  InspectionStep(
    key: 'face_id',
    title: '面容 ID',
    detail: '录入并解锁，确认功能正常。',
  ),
  InspectionStep(
    key: 'panic_log',
    title: '重启记录',
    detail: '设置 → 隐私与安全性 → 分析与改进 → 分析数据，查找 panic 开头的日志；'
        '如果有，说明主板可能重启过，要重点警惕。',
  ),
  InspectionStep(
    key: 'proximity',
    title: '距离感应器',
    detail: '拨打 112（不用插卡），通话时遮挡屏幕上方，看是否自动熄屏。',
  ),
  InspectionStep(
    key: 'touch',
    title: '屏幕触控',
    detail: '长按图标拖动，全屏来回滑动，重点测四个角有没有断触。',
  ),
  InspectionStep(
    key: 'display',
    title: '屏幕显示',
    detail: '· 拨号界面纯白截图：全屏放大，看漏液、彩点和边缘异常。\n\n'
        '· 灰色全屏界面：看老化、透图和烧屏。',
  ),
  InspectionStep(
    key: 'imei',
    title: '查 IMEI',
    detail: '拨号输入 *#06# ，看是否正常弹出 IMEI。',
  ),
  InspectionStep(
    key: 'camera',
    title: '相机全焦段',
    detail: '· 后置：用白纸贴近镜头，逐个测试 0.5、1、2、5 倍，拉高曝光看黑点、水印和彩点。\n\n'
        '· 视频、慢动作、人像模式：全部测试。\n\n'
        '· 前置摄像头：同样检查水印、斑点。',
  ),
  InspectionStep(
    key: 'mic',
    title: '麦克风收音',
    detail: '打开语音备忘录录音，回放听声音是否清晰。',
  ),
  InspectionStep(
    key: 'sensors',
    title: '传感器',
    detail: '测试指南针、测距仪和水平仪（陀螺仪）。',
  ),
  InspectionStep(
    key: 'airtight',
    title: '气密性',
    detail: '· 专业工具测卡槽气密性：指针缓慢下落算正常，快速下落说明漏气。\n\n'
        '· 简易方法：擦干净卡槽，堵住其他孔，从卡槽轻轻吹气；很容易吹进去说明气密性较差。\n\n'
        '· 注意：气密性只能辅助判断是否拆修、换中框，不能作为唯一依据，也不要用力吹。',
  ),
  InspectionStep(
    key: 'erase',
    title: '抹除还原',
    detail: '设置 → 通用 → 传输或还原 iPhone → 抹掉所有内容和设置，重新激活。'
        '激活时检查有没有隐藏 ID、远程锁；进入系统后再看有没有企业监管锁。',
  ),
  InspectionStep(
    key: 'mainboard',
    title: '主板测试',
    detail: '连拍 600 张照片无重启，指南针正常使用，录制视频 30 分钟无重启。',
  ),
];

/// 按键取步骤；未知键返回 null（旧数据里可能带着已删除的步骤键）。
InspectionStep? stepByKey(String key) {
  for (final step in inspectionSteps) {
    if (step.key == key) return step;
  }
  return null;
}

/// 简写标题；未知键原样返回，方便界面显示异常数据而不是崩掉。
String stepTitle(String key) => stepByKey(key)?.title ?? key;
