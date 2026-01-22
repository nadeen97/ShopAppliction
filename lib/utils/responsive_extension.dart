import 'package:project_task/utils/size_config.dart';

extension ResponsiveSize on num {
  double get w => SizeConfig.getScalableWidth(toDouble());
  
  double get h => SizeConfig.getScalableHeight(toDouble());
  
  double get sp => SizeConfig.getScalableFontSize() * toDouble();
  
}
