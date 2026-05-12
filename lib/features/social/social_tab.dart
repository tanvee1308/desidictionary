import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';
import '../../core/providers/content_provider.dart';

class SocialTab extends StatelessWidget {
  const SocialTab({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user!;
    final content = context.watch<ContentProvider>();

    // Total lessons done
    int totalDone = 0;
    for (int s = 1; s <= 40; s++) {
      totalDone += content.stageDoneCount(s);
    }

    // Deterministic friend code from user info
    final code = ((user.name + user.email).hashCode.abs() % 900000 + 100000)
        .toString();

    return CustomScrollView(slivers: [
      SliverAppBar(
        floating: true,
        backgroundColor: AppTheme.ivory,
        elevation: 0,
        titleSpacing: 22,
        toolbarHeight: 72,
        title: Text('Social',
            style: AppTheme.display(28, color: AppTheme.textDark)
                .copyWith(fontStyle: FontStyle.italic)),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 100),
        sliver: SliverList(
          delegate: SliverChildListDelegate([
            // ── User stat card ────────────────────────────────
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF5C0A1E), Color(0xFF3A0512)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      // Avatar circle
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: AppTheme.gold, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            user.name.isNotEmpty
                                ? user.name[0].toUpperCase()
                                : 'U',
                            style:
                                AppTheme.display(20, color: AppTheme.gold),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.name,
                                style: AppTheme.display(18,
                                    color: Colors.white)),
                            Text(user.langName.toUpperCase(),
                                style: AppTheme.body(10,
                                    color: AppTheme.gold,
                                    fw: FontWeight.w700,
                                    letterSpacing: 1.2)),
                          ]),
                    ]),
                    const SizedBox(height: 18),
                    // Stats
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _stat('${user.words}', 'Words'),
                          _divider(),
                          _stat('${user.streak}', 'Days'),
                          _divider(),
                          _stat('$totalDone', 'Lessons'),
                        ]),
                  ]),
            ),
            const SizedBox(height: 8),

            // ── Diamond divider ───────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Center(
                child: Transform.rotate(
                  angle: 0.785398,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(color: AppTheme.red),
                  ),
                ),
              ),
            ),

            // ── Learning circle ───────────────────────────────
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Learning circle',
                      style: AppTheme.display(20, color: AppTheme.textDark)
                          .copyWith(fontStyle: FontStyle.italic)),
                  GestureDetector(
                    onTap: () => _showAddFriend(context),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                          color: AppTheme.red, shape: BoxShape.circle),
                      child: const Center(
                          child: Icon(Icons.add,
                              color: Colors.white, size: 20)),
                    ),
                  ),
                ]),
            const SizedBox(height: 12),

            // Empty state card
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 24, vertical: 36),
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppTheme.border),
              ),
              child: Column(children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppTheme.ivoryM,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: DesiIcon(
                        type: DesiIconType.person,
                        size: 28,
                        color: AppTheme.textMid),
                  ),
                ),
                const SizedBox(height: 14),
                Text('No one yet',
                    style: AppTheme.display(20, color: AppTheme.red)
                        .copyWith(fontStyle: FontStyle.italic)),
                const SizedBox(height: 6),
                Text('Share your friend code to learn together —\nprivately.',
                    textAlign: TextAlign.center,
                    style: AppTheme.body(13,
                        color: AppTheme.textLight, height: 1.65)),
              ]),
            ),
            const SizedBox(height: 12),

            // ── Friend code card ──────────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 18),
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.border),
              ),
              child: Row(children: [
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('YOUR FRIEND CODE',
                            style: AppTheme.body(10,
                                color: AppTheme.textFaint,
                                fw: FontWeight.w700,
                                letterSpacing: 1.2)),
                        const SizedBox(height: 4),
                        Text(code,
                            style:
                                AppTheme.display(28, color: AppTheme.textDark)
                                    .copyWith(fontStyle: FontStyle.italic)),
                      ]),
                ),
                GestureDetector(
                  onTap: () => _shareCode(context, code),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.border),
                        borderRadius: BorderRadius.circular(10)),
                    child: const Center(
                        child: Icon(Icons.ios_share,
                            size: 20, color: AppTheme.textMid)),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ),
    ]);
  }

  Widget _stat(String val, String label) =>
      Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Text(val, style: AppTheme.display(24, color: Colors.white)),
        Text(label,
            style: AppTheme.body(11,
                color: Colors.white.withOpacity(0.5))),
      ]);

  Widget _divider() => Container(
      width: 1,
      height: 32,
      color: Colors.white.withOpacity(0.2),
      margin: const EdgeInsets.symmetric(horizontal: 20));

  void _showAddFriend(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: AppTheme.ivory,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(28),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                  color: AppTheme.border,
                  borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          Text('Add a friend',
              style: AppTheme.display(22, color: AppTheme.textDark)),
          const SizedBox(height: 8),
          Text('Enter their 6-digit friend code to add them to your learning circle.',
              textAlign: TextAlign.center,
              style: AppTheme.body(13,
                  color: AppTheme.textLight, height: 1.6)),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Enter friend code',
              hintStyle:
                  AppTheme.body(14, color: AppTheme.textFaint),
              filled: true,
              fillColor: AppTheme.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide:
                      const BorderSide(color: AppTheme.border)),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide:
                      const BorderSide(color: AppTheme.border)),
            ),
            textAlign: TextAlign.center,
            style: AppTheme.display(18, color: AppTheme.textDark),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14))),
              child: Text('Add friend',
                  style: AppTheme.body(14,
                      color: Colors.white, fw: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }

  void _shareCode(BuildContext ctx, String code) {
    ScaffoldMessenger.of(ctx).showSnackBar(
      SnackBar(
        content: Text('Friend code $code copied'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
