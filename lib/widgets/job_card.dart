import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/job_model.dart';

class JobCard extends StatelessWidget {
  final JobModel job;
  final VoidCallback? onTap;
  final VoidCallback? onSave;
  final bool isSaved;

  const JobCard({
    super.key,
    required this.job,
    this.onTap,
    this.onSave,
    this.isSaved = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppBorderRadius.md),
          boxShadow: const [AppShadows.sm],
          border: Border.all(
            color: AppColors.divider,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with company and save button
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Company Icon
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(AppBorderRadius.md),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.business,
                        color: AppColors.surface,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  
                  // Job info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Job title
                        Text(
                          job.title,
                          style: AppTextStyles.h4,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        
                        // Company name
                        Text(
                          job.companyName,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        
                        // Meta info
                        Wrap(
                          spacing: AppSpacing.md,
                          runSpacing: AppSpacing.xs,
                          children: [
                            _buildMetaItem(
                              Icons.location_on_outlined,
                              job.location,
                            ),
                            _buildMetaItem(
                              Icons.access_time,
                              job.jobType,
                            ),
                            _buildMetaItem(
                              Icons.schedule,
                              job.timeAgo,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  // Save button
                  IconButton(
                    icon: Icon(
                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                      color: isSaved ? AppColors.warning : AppColors.textHint,
                    ),
                    onPressed: onSave,
                  ),
                ],
              ),
            ),
            
            // Skills tags
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: job.skills.take(4).map((skill) {
                  final isMatched = job.matchedSkills?.contains(skill) ?? false;
                  return _buildSkillTag(skill, isMatched);
                }).toList(),
              ),
            ),
            
            const SizedBox(height: AppSpacing.md),
            
            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(
                job.description,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            
            const SizedBox(height: AppSpacing.md),
            
            const Divider(height: 1),
            
            // Footer with salary and match score
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  // Salary
                  Expanded(
                    child: Text(
                      job.salary.displayText,
                      style: AppTextStyles.h3.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  
                  // Match score badge
                  if (job.hasMatchScore) ...[
                    const SizedBox(width: AppSpacing.sm),
                    _buildMatchScoreBadge(job.matchScore!),
                  ],
                  
                  const SizedBox(width: AppSpacing.sm),
                  
                  // Apply button
                  ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.surface,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppBorderRadius.md),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Ứng tuyển',
                      style: AppTextStyles.button,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetaItem(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 16,
          color: AppColors.textHint,
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildSkillTag(String skill, bool isMatched) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: isMatched ? AppColors.primaryLight : AppColors.background,
        borderRadius: BorderRadius.circular(AppBorderRadius.full),
        border: Border.all(
          color: isMatched ? AppColors.primary : AppColors.border,
          width: 1,
        ),
      ),
      child: Text(
        skill,
        style: AppTextStyles.bodySmall.copyWith(
          color: isMatched ? AppColors.primary : AppColors.textSecondary,
          fontWeight: isMatched ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildMatchScoreBadge(double score) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.warning,
            AppColors.warning.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(AppBorderRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.star,
            size: 16,
            color: AppColors.surface,
          ),
          const SizedBox(width: 4),
          Text(
            'Phù hợp ${score.toInt()}%',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.surface,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
