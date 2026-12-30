Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52622606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 11:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=N1ItshnI
Received: by kanga.kvack.org (Postfix)
	id 234596B05BA; Wed, 30 Dec 2026 06:58:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E5196B05BB; Wed, 30 Dec 2026 06:58:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FB536B05BC; Wed, 30 Dec 2026 06:58:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DA86C6B05BA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:58:14 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E6A63C0BAC
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:58:13 +0000 (UTC)
X-FDA: 85600501266.30.F9939FD
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	by imf24.hostedemail.com (Postfix) with ESMTP id 60BF1180010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:58:10 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=N1ItshnI;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf24.hostedemail.com: domain of 770722922@qq.com designates 203.205.221.235 as permitted sender) smtp.mailfrom=770722922@qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798631891;
	b=P3tsHx2kYyWjcoOBTJhInwCy5Zy/J7KEuk4EtFCsXqJGz/ITlg5w+WJ6AMHKD9V+9vT9Zk
	WpvumuqT/Ny5uqw4ulCtwGW43wl4xdQAsGRJs1oYubDq3NiXNgYWyMrG5yeyeHAkRmYewr
	MW2SwbuHUhBKvQshqSUUG4jHR1XFCTw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798631891;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ZaXujyLXItTbpxE3TsuYueV9gHfzhoUoX3XEM4ET4jI=;
	b=ZbGY/LmTJNTivowq20wrvlsii8XcobBFkGs4bXoK3YjQnbLs0L2BtqdD3soU0UXUCk0d80
	VSt7iE805F41topHPpEr0g7yqWR45Ir/xAZ7VF8R5xX6lRq8Yw7B/f+fnEa47XE3spQnEj
	HiNXvDph+Tq32LbNMUhhx8E4MGFLnIA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=N1ItshnI;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf24.hostedemail.com: domain of 770722922@qq.com designates 203.205.221.235 as permitted sender) smtp.mailfrom=770722922@qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798631886; bh=ZaXujyLXItTbpxE3TsuYueV9gHfzhoUoX3XEM4ET4jI=;
	h=From:To:Cc:Subject:Date;
	b=N1ItshnIVxPRJ3Aiz4QHq9mNmGv+gyYp+N11VIZHLywWcEos4x587luVEQK4ciOrk
	 H+NPXmC46UB3EHl5qFfXv0ugrZ00ztlAukMlozM0repe0B+Ql0GGEtOdoAFF/a39C5
	 NpDo/GxWA7y8FwVhWXaeNijBnoOzX38h5ZLhdsKY=
Received: from localhost.localdomain ([220.194.24.212])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id E831EA34; Wed, 30 Dec 2026 19:58:03 +0800
X-QQ-mid: xmsmtpt1798631883tdx3k3yy2
Message-ID: <tencent_0E5C8D3DEE00A472AF0AF51DEEAEBB3C8208@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+LSeyD0LOs8eI8mTNDjvfds4TBXH4abu2qFXxTZvpjHNdL+DxA4
	 ruVDNd7pkH1d+WNUcnUR6r/szoW0/VuwImqrjakQq0kVf40Uh/5x1ECtLHb1pPbb3QPNPvH6zvrg
	 j8NoiQT45RLewVkAVStHi5PuGHGlSFuqQ8plCKDgNoMwVDI1Kp3YNEOLmZXHQAf/hnxuhhw21N8a
	 dpB3Er1ZlgAOjYBl/CmOrscKcYGC+xuyc7TPZzUYwAw+BsNPBYy2EvijipQtiW4L4yokji7tcCVA
	 Ogv6UyZgIw8sfR2v60MWBQyM9lXycELuUZU4O6o/Od7D8fO8EjOA7InCnqkVbrCD+L5SPU8gplQc
	 DNUlmnvLoBuSPwYIWos/n1BVFzJR8dSM9+1K9owAJRE8+Ad2t2RZR32U5OZE7aHb3r9TtEMIhXLR
	 Beug6j2GyFKDjWLu3qgUGa8/N7nWnUy59qZqRHlrGH7iUEJ8zjM44xTnhcYCl1wBa2/JhYgByqvz
	 /0okeRAb46d173GCYgZm8nRqZy+8KpYh8VtP369u1m9qzC5EoT2tqFvitoht0WdA0ZUvRJchpkBj
	 z2n1iTXHr1bh7MHtoKjHwPkd23NaJ9FG5R1HVoEo5rbXy+OyvR2tYauvyqYVdNwiafoVziVqw/3X
	 m9UzxsDo0pi1a6/h76j/8f9l0E//WhzbD2ZCQOM9scc/+OdUYlc10F3fPdB+g/baL91Z1VhL81g/
	 IYkPIN9eULGAVNfWLG0beGv4PVYSr9uSTdGurxW9sZufVj9gyZKCn0//vlWjpamRODmczhySjNrQ
	 932asgUnnucqwjDXsnxHqTIF0lcGHZxapNTVfogE5dxH5lKO7tKKs8ZSrMY/ToGazxNfDbeKqTBX
	 gadtbreYp1cDjlbgkX/PPXfOqrl3UavFxirryfrGYQneMlnxEkV81SqP7SLwZGr7rAUHvHS9FJ03
	 kqsIkxWefVtEg8qL/A/nx3LIEWhJ3s2NbL6ohYXB9fyvqR8zVuaIqrp1pfZrlCicNfkgFCJfPU5/
	 xvmL1glMtroIoR2/m8lklI93hYzVWnx4yqP9X1LpEBTEVlAfkR3tz0hUj+sS05jEYuY6cDlBPIyT
	 lkjVLQKPs5eiPuLyYAhaGcTeNPjVsjKDRKJ4VwrcRnz9TNH+VfjzzQPxxdUAN0Q6J16aZCXJ/l6X
	 ZKD48=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Shuai Liu <770722922@qq.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	linux-mm@kvack.org,
	Shuai Liu <770722922@qq.com>
Subject: [PATCH v2] tools/mm: slabinfo: use qsort for alias reports
Date: Wed, 30 Dec 2026 19:57:29 +0800
X-OQ-MSGID: <20261230115729.42920-1-770722922@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ec8mwooh1zhgxkddaqzwgbj1mf7tbfmj
X-Rspamd-Queue-Id: 60BF1180010
X-HE-Tag: 1798631890-699837
X-HE-Meta: U2FsdGVkX19p30NFTItS7v1oTaL4Agv+kyP15+rr9gSYjKLy5mMJEAIOz2ttoBbYfZxZn+MmFHiv2rDXIkhiiWaURg1lIcdjFmSXi+7fW27qJlo+GvGR4QpOBImSJJ7ssvYzdfFp949cCnk/poWmJjMQLMtPapFZyl/NofCM1u3C7C0tPOIZhtbJwOx4nGDK5IvUc79DoI5uqj0MAAxcj5nFvI/AOFtW+x38eUD26gTcOT9TMRekqzjIvdi6SLwScXYsh64X1jwvNH3zUxdKDqGEuGtREuTCR37oo5iQPsP7Gxn0qxfavPUt9QKAK6j71m7ko3M5iMlW4WJoA/ArezH95kt6ZeLvR2n632WmNKMBx73djUs6LF0OcEyD+bZKALhUgXM7cZ2195YHTMnHB97bADJNcU1EQVtzyJMrDa0+rG8348whLD+J6hE+MwX3XteIo1Wo09QyKb2CeuyeQdDzs8fgdJ/rIZ02tewUD2OPrQR3DTn6oCM/dChNroZNr7o/rjralXBAFSQeiG2B/fNhQKBcRmfWBdK4WYwvctRKtI3bgCnPskFZZmz1EqEC1LcjycJxjKOj1G4DA2MKijuV4nG2hPVy58CsKvT9I6HPiWaBOMcFRM6/KaHr9+2IMkrWEfPdaGCoOEFuFZ12cJktStPcXmXxyeSTW/EyQHFeU8bpKMqLuIYIJXinaIcqADp2GkDHqsS/7+ht4dz1m6MyiRNJpP2OgO4rkBZtdCObU4rpIj5WDZzWkcOMivyGI4v2HMWQJlYUyn+1H3N6ui4dBlrTQU48yZI2m8Aq2GgTIdiNUsMcrV6xxDDWsMAE/v9OtEXZhAfLVHNmMeRBK0DpkrC4VXrjDjsefwBqY46RjcJaDlfh0QpIhjJpMCyquR2bFVtat5nq9UcnJPoTH+yJ8k/ee88DdCdv+GnXIRKg3rWqbC77FtKVbuqViiBKQacAf+15PhlS+ZWssnE
 GYo17S+4
 wCVSmcCOmKufwC+20d3Bxr9TJIfF3ADxpSBI+mkUxr0Lyc1pDlflDVUP1oXdbsn1kPZo8CLlQqRy33B2juOtOcHD3A8o2GxiXJ9ZgCApbmww2nVlqFlGUjmd3XWI70A6GQ87T2CgCVk6nCwPyQsM7q2gT9aM3nffQpXYgtsScjHJONvuNzbLhupefd6aAOnnF7WhQdHfTJMfxqHzMy0SR71akWxFsqzm9lkY+ROIK79tsHqrqsJYgfNoQ0QNRks/epOkEFJZ38GajjV4hZY0oPGkGINwzTuxqRMfB0KZKxFraxknxpCEeNyaEouNcEjMJIvQDCfYtQ3M+k66qsfse2NH1hxlcUSigRLeTjnB/NI5No3fGmHU9Envl1OMdbmENrStRflrP/+cmwYi6p091C2A+JHT8b+D/jj8eAoL3edk8KiMwTaBFp6c8TQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nested loops in sort_aliases() compare every pair of aliases,
including when the input is already sorted. Replace sort_aliases()
with qsort() on the alias array before linking the entries to their
slabs.

Keep the case-insensitive primary sort, and break ties between target
names with strcmp() so alias() groups each distinct target onto a
single line. Note that this introduces a minor output behavior change
when target names differ only by case (e.g., ":A-..." and ":a-..."):
whereas the previous strcasecmp()-only sort could leave them
interleaved and spread a single target across multiple output lines,
the strcmp() tie-breaker keeps identical target names contiguous and
can therefore reduce the number of output lines. Within each target,
aliases are ordered by name. Inverted reports continue to sort by
alias name alone.

Also drop the redundant show_alias check from the comparator, since
alias() is only invoked from main() when show_alias is set.

Compared alias mappings and single-reference filtering with the
original for 0 through 500 entries at selected sizes, including
targets that differ only by case. A synthetic benchmark sorting
500 shuffled aliases 150 times used 9 ms of CPU time versus 49 ms
in the normal view, excluding sysfs reads and output.

OpenAI Codex assisted with identifying the issue, preparing the patch
and testing it.

Signed-off-by: Shuai Liu <770722922@qq.com>
Reviewed-by: Hao Li <hao.li@linux.dev>
---
Changes in v2:
- Mention the output behavior change when target names differ only by case
  (which can reduce output lines) in the commit message.
- Mention dropping the redundant show_alias check in the commit message.
- Use full name in Signed-off-by.
- Add Reviewed-by from Hao Li.
- Rebase onto latest mainline (no code changes).

v1: https://lore.kernel.org/r/tencent_E874F7A75D5041984657770DD2E8D7B27A07@qq.com

 tools/mm/slabinfo.c | 38 ++++++++++++++++----------------------
 1 file changed, 16 insertions(+), 22 deletions(-)

diff --git a/tools/mm/slabinfo.c b/tools/mm/slabinfo.c
index 116625bd111..07fa284826f 100644
--- a/tools/mm/slabinfo.c
+++ b/tools/mm/slabinfo.c
@@ -1107,29 +1107,23 @@ static void sort_slabs(void)
 	}
 }
 
-static void sort_aliases(void)
+static int compare_aliases(const void *left, const void *right)
 {
-	struct aliasinfo *a1,*a2;
-
-	for (a1 = aliasinfo; a1 < aliasinfo + aliases; a1++) {
-		for (a2 = a1 + 1; a2 < aliasinfo + aliases; a2++) {
-			char *n1, *n2;
-
-			n1 = a1->name;
-			n2 = a2->name;
-			if (show_alias && !show_inverted) {
-				n1 = a1->ref;
-				n2 = a2->ref;
-			}
-			if (strcasecmp(n1, n2) > 0) {
-				struct aliasinfo t;
-
-				memcpy(&t, a1, sizeof(struct aliasinfo));
-				memcpy(a1, a2, sizeof(struct aliasinfo));
-				memcpy(a2, &t, sizeof(struct aliasinfo));
-			}
-		}
+	const struct aliasinfo *a = left, *b = right;
+	int cmp;
+
+	if (!show_inverted) {
+		cmp = strcasecmp(a->ref, b->ref);
+		if (cmp)
+			return cmp;
+
+		/* alias() groups targets by exact name. */
+		cmp = strcmp(a->ref, b->ref);
+		if (cmp)
+			return cmp;
 	}
+
+	return strcasecmp(a->name, b->name);
 }
 
 static void link_slabs(void)
@@ -1155,7 +1149,7 @@ static void alias(void)
 	struct aliasinfo *a;
 	char *active = NULL;
 
-	sort_aliases();
+	qsort(aliasinfo, aliases, sizeof(*aliasinfo), compare_aliases);
 	link_slabs();
 
 	for(a = aliasinfo; a < aliasinfo + aliases; a++) {
-- 
2.43.0


