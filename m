Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76AA0606A69F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHTh2zYT
Received: by kanga.kvack.org (Postfix)
	id A691B6B05C2; Tue,  8 Dec 2026 09:45:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A18D16B05C3; Tue,  8 Dec 2026 09:45:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E1E96B05C4; Tue,  8 Dec 2026 09:45:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F2AAA6B05C2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:45:18 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E4D8B80C60
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:17 +0000 (UTC)
X-FDA: 85521088674.20.6E1F847
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 33671C0019
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:16 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cHTh2zYT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741116;
	b=fr8lMoQoEFMRpGMghV65fkcjRpjUnyL1MoCsMIa2kzb7WoJ8mjogojszc4RW4TSgfrJh2s
	JAQGKHjZLHQO5nX2j63Ydp7/NttieW2mWjg0OoflxBW5oHaqpO8nJTsMkhFZVjIBCjyJRO
	kGlETX0FhG7ME0W7+uWi+X2urcozMVc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741116;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LksrO3yzQMTnVSmGDODRUqPB1qnMjSDd/LK0Whnnq0U=;
	b=ukbkbdSVyMFgFJscbVBLLaU8E/f/8AyUOcBkZzetCzcWa3cVV9vtpLxoRFV6Pyr25evgw1
	GJdL5ca0MI5k85OuXF+2NTl35jqpXBFeGlUSsMJCSys2YAczXwH2t1VIUuToCFEc2HfSpe
	PTwOcWeHAPotQSqiUEK3ug2bqS8j4Xo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cHTh2zYT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 438084057B;
	Tue,  8 Dec 2026 14:45:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 730F71F0092B;
	Tue,  8 Dec 2026 14:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741115;
	bh=LksrO3yzQMTnVSmGDODRUqPB1qnMjSDd/LK0Whnnq0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cHTh2zYTuFoEg036rl4nfU1/fIIzd8CCC1oLJw7G0XkQA0ighSAE12vXzpL1tEHwW
	 v+LHAKFl0SCiaTahjX4p5/8XzyONGeBy88FR2hse0x+Ei3rWw2gaYuk3Sl9q/QLAYO
	 fpuBkkvORTRaCxqepBwmhuDBwIHtVsBoA7vf4ZiFQ1KGaafNkjDKEZGXL9WMWIfk9x
	 1VpDGycN3JcRf4VhGOLD8C/Q3EkK1aEVawaTSgvSUmUl7BP4ZretNjI5eayQgBzfem
	 e5S9cPByHfsNgcBtPHRphOQ0lsIV6gEJkWmcFE1MI1egRmJvE5ExAzBOq+yZkcH+3T
	 ZpHOlPjA732Tw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v12 01/30] userns: Factor out idmap validation and commit helpers
Date: Tue,  8 Dec 2026 16:44:31 +0200
Message-ID: <20261208144501.1176622-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: o5sqacfennubkm7dy75xigd95efgjai3
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 33671C0019
X-Rspamd-Server: rspam07
X-HE-Tag: 1796741116-170840
X-HE-Meta: U2FsdGVkX1/aqDt22LbsVoYyGVjH9hKGbsQeuNfJNYudGkD7O5ErbZQVD8K2Tfv+H9VPorFZiIExFLB179M/8X2Fkck/CkL+6P1NAy1H9pV1IdfnfwCK5WZaZmEhhJhCMGM8mT06Yy0LxEwmm0Zsx6kcUdqiYwWco4unK3qyVgUng1khuv+RBTYmZRSlXL8FS1RNXmIXDDUpojSljJZXMn8shFpTxhA9CIxcpSrd/BfHJTgSFsfkA2roQ3L4jnas/8Qc6yF0HDawB+wy1KLNZz6LnYM4PluN2WhaI8JfpKxbcj+grTpIxO0oAFzODiaYNDyR0jiLGlD3H1wGzBiW6Rl+ioLuj5R/V9SDRlPjU8YEISO+CNTFu/5ssYvtVAp0U/WKJsPN9O7/XV7W206Tn1RhTMn7Yvtfivtsu5RMToWp7ZeyvclxjHTkhUFlNeFZ0QBreEN6VSfwiH7BnDOBU8eKaM46Y/hlcVZCkNzbppbt8k5qEA9EUaIOuWQwW5HE4oQJALuG27LA9e6VUXnyDC/HiJZQ2eAutUctoGD0BO2FX1t0IR4+bxq18jIHcjvQQLDtpQQCMWTpwkKxtqMBf9bhtc0xhv3mpGNlmYdfrDZ8p060N0Y/SHiqohbiPVlVSQzq4wvABpzS6jxdOhBjLzHTnegk3PnKko7+E1ibQ0U/9kIK50WZ9OTcXSZA6YtNWIMYnqkUaIQUkYf2Qfanv//yPl+Ynq3XGa8mohTNIiCE1uHgq9JMB2Heez1kkB3Xw7znJZVXiOtUSansZHUvpKmTXQCSi79dgnIdZp5YgQHna5pcGqTh6ILSZHomAM4GicpnqkYZvaBVDyQhv7YJHi7R49nXIN785ySiBANSO8kROgRrELQ4WmnjKD87VSPANVSK3Db8tWgUt6bBBeYZdivGIaLhRM7u81Du56jCEOO8uw/oi9g89R87YWZhuC31ByZMLQUTk3oFt6cpZpM
 wO6ErlEC
 rKRKaJPKPtwtBtWsFmLlfttVIc2a9Kh6/7ny7Y7L1Twd1G26PNj6hGht6C/9NG2bsPh4pmxcnjE77BsJ+TCKVOJcxGNO5Emwf3+vwlIlK5fcqTsK7ysn3huN2fQ1rYubHKRe3pFwrtbCgjrnyb6B21S4nORKFdyh7tL/0tBvuhOdtD6y2yivOm8Ih5YoaIJFEcob9muDk6stIarRGJqhb4x3gyGT6BG4bIcE90jeLNaTPkC1Ie2W5fdkZasxhyFH0q+RCwbRulo5VgiLaFIPPnm8cVBjfm0Ml2oS21rB3Mcb2rbMu2YZm/1yS7xQZ0L6PpyoJFuxgibF3ydqIrmRwo84yzP5V+Khxtm10zVNcft5TX8/FNIJghZ7bNw6Yis2HmEcLUoRAPlLDZU7zPWU5AaL7yQFbUSv55O9TFet6ppGFKmhC8HoMlYkQyJRw7Ck/wEtLu9oRk5oToWGVlp72J/JDh07DjSdwNlpCZzm9f7IupMMAJOMs09x5AA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

map_write() and its permission helpers validate extent ranges, check
root and unprivileged self-mappings, translate parent ID ranges, sort
extents, and install the resulting map inline for procfs text writes,
preventing non-procfs callers from reusing the same validation and
commit path.

Extract idmap_maps_root(), unpriv_idmap_permitted(),
validate_and_insert_extent(), free_new_idmap(), resolve_new_idmap(), and
commit_new_idmap(). Publish each completed map with a release store of
nr_extents. Use the paired acquire load in ID lookups, procfs iteration
and mount idmap copies so all lockless readers use the same protocol.

Check the extent limit before inserting an extent instead of when one
more line follows the last allowed extent. Both reject exactly the
inputs with more than UID_GID_MAP_MAX_EXTENTS extents with -EINVAL.
Stop clearing map->forward, map->reverse and map->nr_extents on the
error path: a map is written only once and is installed only after the
last failure point, so these are already zero there. No functional
change intended.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/mnt_idmapping.c             |  19 +--
 include/linux/user_namespace.h |   7 +
 kernel/user_namespace.c        | 255 ++++++++++++++++-----------------
 3 files changed, 134 insertions(+), 147 deletions(-)

diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index bed57094cef0..b0d2288b7b75 100644
--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -220,27 +220,16 @@ static int copy_mnt_idmap(struct uid_gid_map *map_from,
 			  struct uid_gid_map *map_to)
 {
 	struct uid_gid_extent *forward, *reverse;
-	u32 nr_extents = READ_ONCE(map_from->nr_extents);
-	/* Pairs with smp_wmb() when writing the idmapping. */
-	smp_rmb();
+	u32 nr_extents = uid_gid_map_nr_extents(map_from);
 
 	/*
-	 * Don't blindly copy @map_to into @map_from if nr_extents is
-	 * smaller or equal to UID_GID_MAP_MAX_BASE_EXTENTS. Since we
-	 * read @nr_extents someone could have written an idmapping and
-	 * then we might end up with inconsistent data. So just don't do
-	 * anything at all.
+	 * A zero count means the map has not been installed. Do not copy it:
+	 * a writer may already be filling in the extents.
 	 */
 	if (nr_extents == 0)
 		return -EINVAL;
 
-	/*
-	 * Here we know that nr_extents is greater than zero which means
-	 * a map has been written. Since idmappings can't be changed
-	 * once they have been written we know that we can safely copy
-	 * from @map_to into @map_from.
-	 */
-
+	/* A published map is immutable. */
 	if (nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS) {
 		*map_to = *map_from;
 		return 0;
diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index 91232053775d..a16577de74ec 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -12,6 +12,7 @@
 #include <linux/rwsem.h>
 #include <linux/sysctl.h>
 #include <linux/err.h>
+#include <asm/barrier.h>
 
 #define UID_GID_MAP_MAX_BASE_EXTENTS 5
 #define UID_GID_MAP_MAX_EXTENTS 340
@@ -35,6 +36,12 @@ struct uid_gid_map { /* 64 bytes -- 1 cache line */
 	};
 };
 
+static inline u32 uid_gid_map_nr_extents(const struct uid_gid_map *map)
+{
+	/* A nonzero count from commit_new_idmap() publishes all extents. */
+	return smp_load_acquire(&map->nr_extents);
+}
+
 #define USERNS_SETGROUPS_ALLOWED 1UL
 
 #define USERNS_INIT_FLAGS USERNS_SETGROUPS_ALLOWED
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 5b046195015e..f6d952b60193 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -319,8 +319,7 @@ map_id_range_down_base(unsigned extents, const struct uid_gid_map *map, u32 id,
 static u32 map_id_range_down(const struct uid_gid_map *map, u32 id, u32 count)
 {
 	const struct uid_gid_extent *extent;
-	unsigned extents = map->nr_extents;
-	smp_rmb();
+	unsigned int extents = uid_gid_map_nr_extents(map);
 
 	if (extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
 		extent = map_id_range_down_base(extents, map, id, count);
@@ -385,8 +384,7 @@ map_id_range_up_max(unsigned extents, const struct uid_gid_map *map, u32 id, u32
 u32 map_id_range_up(const struct uid_gid_map *map, u32 id, u32 count)
 {
 	const struct uid_gid_extent *extent;
-	unsigned extents = map->nr_extents;
-	smp_rmb();
+	unsigned int extents = uid_gid_map_nr_extents(map);
 
 	if (extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
 		extent = map_id_range_up_base(extents, map, id, count);
@@ -678,8 +676,7 @@ static void *m_start(struct seq_file *seq, loff_t *ppos,
 		     struct uid_gid_map *map)
 {
 	loff_t pos = *ppos;
-	unsigned extents = map->nr_extents;
-	smp_rmb();
+	unsigned int extents = uid_gid_map_nr_extents(map);
 
 	if (pos >= extents)
 		return NULL;
@@ -884,6 +881,23 @@ VISIBLE_IF_KUNIT int uid_gid_map_sort(struct uid_gid_map *map)
 }
 EXPORT_SYMBOL_IF_KUNIT(uid_gid_map_sort);
 
+static bool idmap_maps_root(const struct uid_gid_map *new_map)
+{
+	unsigned int idx;
+
+	for (idx = 0; idx < new_map->nr_extents; idx++) {
+		const struct uid_gid_extent *e;
+
+		if (new_map->nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
+			e = &new_map->extent[idx];
+		else
+			e = &new_map->forward[idx];
+		if (e->lower_first == 0)
+			return true;
+	}
+	return false;
+}
+
 /**
  * verify_root_map() - check the uid 0 mapping
  * @file: idmapping file
@@ -900,22 +914,9 @@ static bool verify_root_map(const struct file *file,
 			    struct user_namespace *map_ns,
 			    struct uid_gid_map *new_map)
 {
-	int idx;
 	const struct user_namespace *file_ns = file->f_cred->user_ns;
-	struct uid_gid_extent *extent0 = NULL;
-
-	for (idx = 0; idx < new_map->nr_extents; idx++) {
-		if (new_map->nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
-			extent0 = &new_map->extent[idx];
-		else
-			extent0 = &new_map->forward[idx];
-		if (extent0->lower_first == 0)
-			break;
-
-		extent0 = NULL;
-	}
 
-	if (!extent0)
+	if (!idmap_maps_root(new_map))
 		return true;
 
 	if (map_ns == file_ns) {
@@ -938,6 +939,99 @@ static bool verify_root_map(const struct file *file,
 	return true;
 }
 
+static int validate_and_insert_extent(struct uid_gid_map *new_map,
+				      struct uid_gid_extent *extent)
+{
+	if ((extent->first == (u32)-1) || (extent->lower_first == (u32)-1))
+		return -EINVAL;
+
+	if ((extent->first + extent->count) <= extent->first)
+		return -EINVAL;
+	if ((extent->lower_first + extent->count) <= extent->lower_first)
+		return -EINVAL;
+
+	if (mappings_overlap(new_map, extent))
+		return -EINVAL;
+
+	if (new_map->nr_extents >= UID_GID_MAP_MAX_EXTENTS)
+		return -EINVAL;
+
+	return uid_gid_map_insert_extent(new_map, extent);
+}
+
+static void free_new_idmap(struct uid_gid_map *new_map)
+{
+	if (new_map->nr_extents > UID_GID_MAP_MAX_BASE_EXTENTS) {
+		kfree(new_map->forward);
+		kfree(new_map->reverse);
+	}
+	memset(new_map, 0, sizeof(*new_map));
+}
+
+static int resolve_new_idmap(struct uid_gid_map *new_map,
+			     struct uid_gid_map *parent_map)
+{
+	unsigned int idx;
+
+	if (new_map->nr_extents == 0)
+		return -EINVAL;
+
+	for (idx = 0; idx < new_map->nr_extents; idx++) {
+		struct uid_gid_extent *e;
+		u32 lower_first;
+
+		if (new_map->nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
+			e = &new_map->extent[idx];
+		else
+			e = &new_map->forward[idx];
+
+		lower_first = map_id_range_down(parent_map,
+						e->lower_first,
+						e->count);
+		if (lower_first == (u32)-1)
+			return -EPERM;
+
+		e->lower_first = lower_first;
+	}
+
+	return uid_gid_map_sort(new_map);
+}
+
+static void commit_new_idmap(struct uid_gid_map *map,
+			     struct uid_gid_map *new_map)
+{
+	if (new_map->nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS) {
+		memcpy(map->extent, new_map->extent,
+		       new_map->nr_extents * sizeof(new_map->extent[0]));
+	} else {
+		map->forward = new_map->forward;
+		map->reverse = new_map->reverse;
+	}
+	/* Publish the extents to lockless readers in uid_gid_map_nr_extents(). */
+	smp_store_release(&map->nr_extents, new_map->nr_extents);
+	memset(new_map, 0, sizeof(*new_map));
+}
+
+static bool unpriv_idmap_permitted(const struct user_namespace *ns,
+				   const struct cred *cred, int cap_setid,
+				   unsigned long ns_flags,
+				   const struct uid_gid_map *new_map)
+{
+	u32 id;
+
+	if (new_map->nr_extents != 1 || new_map->extent[0].count != 1 ||
+	    !uid_eq(ns->owner, cred->euid))
+		return false;
+
+	id = new_map->extent[0].lower_first;
+	if (cap_setid == CAP_SETUID)
+		return uid_eq(make_kuid(ns->parent, id), cred->euid);
+	if (cap_setid == CAP_SETGID)
+		return !(ns_flags & USERNS_SETGROUPS_ALLOWED) &&
+		       gid_eq(make_kgid(ns->parent, id), cred->egid);
+	return false;
+}
+
 /*
  * Parse the decimal u32 at *pos, up to the next whitespace or NUL, and
  * leave *pos pointing at that character.
@@ -966,8 +1060,7 @@ static ssize_t map_write(struct file *file, const char __user *buf,
 {
 	struct seq_file *seq = file->private_data;
 	struct user_namespace *map_ns = seq->private;
-	struct uid_gid_map new_map;
-	unsigned idx;
+	struct uid_gid_map new_map = {};
 	struct uid_gid_extent extent;
 	char *kbuf, *pos, *next_line;
 	ssize_t ret;
@@ -981,29 +1074,9 @@ static ssize_t map_write(struct file *file, const char __user *buf,
 	if (IS_ERR(kbuf))
 		return PTR_ERR(kbuf);
 
-	/*
-	 * The userns_state_mutex serializes all writes to any given map.
-	 *
-	 * Any map is only ever written once.
-	 *
-	 * An id map fits within 1 cache line on most architectures.
-	 *
-	 * On read nothing needs to be done unless you are on an
-	 * architecture with a crazy cache coherency model like alpha.
-	 *
-	 * There is a one time data dependency between reading the
-	 * count of the extents and the values of the extents.  The
-	 * desired behavior is to see the values of the extents that
-	 * were written before the count of the extents.
-	 *
-	 * To achieve this smp_wmb() is used on guarantee the write
-	 * order and smp_rmb() is guaranteed that we don't have crazy
-	 * architectures returning stale data.
-	 */
+	/* Serialize one-time installation with all other map writers. */
 	mutex_lock(&userns_state_mutex);
 
-	memset(&new_map, 0, sizeof(struct uid_gid_map));
-
 	ret = -EPERM;
 	/* Only allow one successful write to the map */
 	if (map->nr_extents != 0)
@@ -1052,98 +1125,28 @@ static ssize_t map_write(struct file *file, const char __user *buf,
 		if (*pos != '\0')
 			goto out;
 
-		/* Verify we have been given valid starting values */
-		if ((extent.first == (u32) -1) ||
-		    (extent.lower_first == (u32) -1))
-			goto out;
-
-		/* Verify count is not zero and does not cause the
-		 * extent to wrap
-		 */
-		if ((extent.first + extent.count) <= extent.first)
-			goto out;
-		if ((extent.lower_first + extent.count) <=
-		     extent.lower_first)
-			goto out;
-
-		/* Do the ranges in extent overlap any previous extents? */
-		if (mappings_overlap(&new_map, &extent))
-			goto out;
-
-		if ((new_map.nr_extents + 1) == UID_GID_MAP_MAX_EXTENTS &&
-		    (next_line != NULL))
-			goto out;
-
-		ret = uid_gid_map_insert_extent(&new_map, &extent);
+		ret = validate_and_insert_extent(&new_map, &extent);
 		if (ret < 0)
 			goto out;
 		ret = -EINVAL;
 	}
-	/* Be very certain the new map actually exists */
+
 	if (new_map.nr_extents == 0)
 		goto out;
 
 	ret = -EPERM;
-	/* Validate the user is allowed to use user id's mapped to. */
 	if (!new_idmap_permitted(file, map_ns, cap_setid, &new_map))
 		goto out;
 
-	ret = -EPERM;
-	/* Map the lower ids from the parent user namespace to the
-	 * kernel global id space.
-	 */
-	for (idx = 0; idx < new_map.nr_extents; idx++) {
-		struct uid_gid_extent *e;
-		u32 lower_first;
-
-		if (new_map.nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
-			e = &new_map.extent[idx];
-		else
-			e = &new_map.forward[idx];
-
-		lower_first = map_id_range_down(parent_map,
-						e->lower_first,
-						e->count);
-
-		/* Fail if we can not map the specified extent to
-		 * the kernel global id space.
-		 */
-		if (lower_first == (u32) -1)
-			goto out;
-
-		e->lower_first = lower_first;
-	}
-
-	/*
-	 * If we want to use binary search for lookup, this clones the extent
-	 * array and sorts both copies.
-	 */
-	ret = uid_gid_map_sort(&new_map);
+	ret = resolve_new_idmap(&new_map, parent_map);
 	if (ret < 0)
 		goto out;
 
-	/* Install the map */
-	if (new_map.nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS) {
-		memcpy(map->extent, new_map.extent,
-		       new_map.nr_extents * sizeof(new_map.extent[0]));
-	} else {
-		map->forward = new_map.forward;
-		map->reverse = new_map.reverse;
-	}
-	smp_wmb();
-	map->nr_extents = new_map.nr_extents;
-
+	commit_new_idmap(map, &new_map);
 	*ppos = count;
 	ret = count;
 out:
-	if (ret < 0 && new_map.nr_extents > UID_GID_MAP_MAX_BASE_EXTENTS) {
-		kfree(new_map.forward);
-		kfree(new_map.reverse);
-		map->forward = NULL;
-		map->reverse = NULL;
-		map->nr_extents = 0;
-	}
-
+	free_new_idmap(&new_map);
 	mutex_unlock(&userns_state_mutex);
 	kfree(kbuf);
 	return ret;
@@ -1213,20 +1216,8 @@ static bool new_idmap_permitted(const struct file *file,
 	/* Don't allow mappings that would allow anything that wouldn't
 	 * be allowed without the establishment of unprivileged mappings.
 	 */
-	if ((new_map->nr_extents == 1) && (new_map->extent[0].count == 1) &&
-	    uid_eq(ns->owner, cred->euid)) {
-		u32 id = new_map->extent[0].lower_first;
-		if (cap_setid == CAP_SETUID) {
-			kuid_t uid = make_kuid(ns->parent, id);
-			if (uid_eq(uid, cred->euid))
-				return true;
-		} else if (cap_setid == CAP_SETGID) {
-			kgid_t gid = make_kgid(ns->parent, id);
-			if (!(ns->flags & USERNS_SETGROUPS_ALLOWED) &&
-			    gid_eq(gid, cred->egid))
-				return true;
-		}
-	}
+	if (unpriv_idmap_permitted(ns, cred, cap_setid, ns->flags, new_map))
+		return true;
 
 	/* Allow anyone to set a mapping that doesn't require privilege */
 	if (!cap_valid(cap_setid))
-- 
2.47.3


