Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ADBD606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZvv7U4p
Received: by kanga.kvack.org (Postfix)
	id 5B5856B05BE; Mon, 21 Dec 2026 21:51:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58D2F6B05BF; Mon, 21 Dec 2026 21:51:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47B9A6B05C0; Mon, 21 Dec 2026 21:51:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 12E496B05BE
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:44 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8504A1C54A8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:39 +0000 (UTC)
X-FDA: 85570093518.12.246F17F
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	by imf15.hostedemail.com (Postfix) with ESMTP id A4E40A000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:37 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AZvv7U4p;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907897;
	b=j/FjQiyLvaA6Ece8FN3WP7XVzWFE/lbTPYLluTj4TeKsVbOG9emADQYLFbCBCWnLRycHgd
	6NUIlgQ6iHFJhGy3b/LpiYb06TyrOMVvqxliOGIWduPB5u7D2whyDlh6LzIgT9cvj8P1p6
	uUjOhWJnZYlunVGbRkj8ULWWFciBgHM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fEBdUxapXR6RQGP86HZWgvz3NdPxEIH3N2F0SvvKTtk=;
	b=tPxf4kBms0qApJogPjuMCTIw8MSlP8mrbnrQq+UtM06YoycrP7iiSeeeoVjSi2ma6PUPYO
	Cg96xOohs39suQ7ckqep4R3rYoDhZEDmwqNhT/Hz90t5SdC5obhJBkgktNeqrJfrEwuaEu
	ohbHgkMRT7a57NFVSL6W1dot9HeueGo=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AZvv7U4p;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so157784b3a.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907896; x=1798512696; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fEBdUxapXR6RQGP86HZWgvz3NdPxEIH3N2F0SvvKTtk=;
        b=AZvv7U4pBh8a2S1+aozfE1V98Q08lTL9dbFPfA/TqkJD+9OzCd2ZAyRsATTtVORWDv
         2+hqHairxyzPbXp7XQZ47rypWUOA4PZEZdXMf8igTWZ2bBw9EYWRcgtbUN6jHQIFn2wO
         /Ja35GrSYI+BdrMezWJ1jdOjyHKdoZMbiBYtXAa1tg5eP88iMUOwK0zRy6GliBp0UwmG
         4QLhbuPj2cLmp/H8bSG5snYTDnjEgI6IzI2ejT7D+5mbDa9KP2P+aaWUk0rUkdcl7iUN
         rTDWk/A9mnozeld9VnabkSev5B0SRMvdRjBmHSxrZfw9fx54toEG86cFGt4qutzAyYra
         Sixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907896; x=1798512696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fEBdUxapXR6RQGP86HZWgvz3NdPxEIH3N2F0SvvKTtk=;
        b=cr7VLGXZhZui8stwpnpbbsw6dU1c+zVDh5oeIklEXshyuRtJ6nvr/MjPDE0JYoUDMd
         lvGoRKJnA1cgCB2UqQcApD3qLvnIoI5n77NODybcVVTpZ6/ZENB5CiYFGZl4JEAdHMJs
         zDn8z2spN2arjhdm2DNk0BeqOUk/1m8yo/QgFu7ZZqWD6WLzr9CByMeNqYMGsZU8as0B
         vsuOVDwOPolbyRl1SJ2qnTcS4RriKWzZQiV7tqQjHV4GiZJONctTWOEh4qxmBHc/+nBQ
         ju/rZzpbOAhip9+Fwg9tE/dYjNG/Ir7EDgDTYfX1ceeOutl/szAAOF2chkbe/9LFj2OK
         qLVA==
X-Gm-Message-State: AB4q+uHL+lKJ5/rQ3c0ZuP65j9wtSaQYmY4BUH7IainmoI95bC2iCe2j
	YC5rEvCZXp+7ONPBiW4UYNk4czaOcWqUv7LUjO9MJNhN0Aw3qOVhDEt+YJHDbyfKxI0=
X-Gm-Gg: AZFdTZeqIUOF+7QWLXOfpe9lprwSas8mwMwog3AEeQeBAjhN/pilh3XHc5f6CntAlGn
	MzyP8yX2bOV7W3GFNTcN1CQbr5fckxYJf6UUmk7J7hSs2iPKUOsDWCPTYu/w+BaoG4Ge/5QEmJ7
	jG4iPfkEm2G4z7TOTV2OoHaotcMKn77rybmvIadQf7RIgUw5Jxi8ILEH1KIHyCB0+0H8WD5Pjlk
	rdd4Cn4U+PM6DFngUYcB4a080RSx5oJgXXpjVhQwPg4CkLOBGQv9+sRF1JyIQ7wxtubTbszdMLj
	9kgEX6A2ycfiw6U1ll9F+eqN1zkDG4hy2o8swxG3AOPH4AEjk8mAp5ku8F4ZSAJd1lCtubXrr+O
	+z/5Mx/6iu38h8qn/KX6E9PnV37HKqcBeigrFjb9nRN4OCrFeSZh/hGnZJc6RC91WdhBGihWBw1
	ZZz6oAsl++07EFjpE3k+9D4UG4lfsYpNw5F6F1FWZb/xzUcjL8hfzQU9jJeMPFmls2YRwQAPCWQ
	7PJdW8ijwMvayyY0N87JC5/cyHBQqr8HRPDl1myUiDfhfVOWrC7sCfWLSQoMDZvYm1Vn48eSwuC
	8vCHcMKA4veaQ8xrH3LXESZSydMa4aHMgUK4eOdAfkAReuKfOODUzUMHJ0UFWJzbNmR9U/bZ41m
	Cgzrgqt58
X-Received: by 2002:a05:6a00:3cc4:b0:8e1:1559:8fb8 with SMTP id d2e1a72fcca58-8f274da67dbmr604031b3a.18.1797907896447;
        Mon, 21 Dec 2026 18:51:36 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:36 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 05/15] mm/swap: introduce swap device iteration helper
Date: Tue, 22 Dec 2026 10:50:45 +0800
Message-ID: <20261222102026.16f384397572-6-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: A4E40A000B
X-Stat-Signature: q887fshu8haoh1kwm1rsapuqeiijkwna
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797907897-59397
X-HE-Meta: U2FsdGVkX18gMWAGYzzQ2yVxqln2oaoqmR/bWoR0YCKTqagT4PZYZ3nQLTI7wkZoyDz2QghEFcbb+hPsfoekPDnrxCfw3GT407TTQxEJnWeZjLd16h3nleT+1LxkBmM0HsHYTavjjpMaDp4oeokodIoxRRef4f1XsexYg7uv6BcvFqyd9kfyDEz/tQ5SpbwqHfnrdQh3+OK3p5MQ30qRNAFqvC5iuFPwip5cYHAh7p40CjbVH6B+IgtDaN3jQoColf7U9mUD9f0JCIc1dmCNcckiOD2r8l0Y5xZTy0uqQoFBOn7yNr+FW5nCi4K1DL71YqUyDHIatu1MDscUGRNIBZXTVuNBY0eQbBtM+0E6i6xovr73J94AmeyocEhc1Xcvuiz/PgyzzA9qOaEIHA7Kpb1E4v5YYP9LPxTzX6ATeL1DYdN3eIEbaYpkqZhIhDCfqDX+OFJcTk3d56hJ7/7ex+QpChgL0b0/bDyREJfzc9sjcDQ8KfRc9JKh00DZACJPMOnpE1WK0mpITVCPVQwxZPpXrPD9+JfSuFGDE5d176cnLVP3OUqPHz0j2js1kmU+UdxtbTVx3CUzqiaNFB1B8wwiLUlNyhXXimzcYR6SW36E8ayQkQX/Mh8a9QecHDDCdqfkAibgQe39RezbJ/XDwyrovGJBMDnhZC3xrSsiebONXMKTAXLcgXls5DxCqm4W4HEItyZ9Z/260MbCh9nkv8qKshVM7bDdkoLbk8jwyO7gBKJRIwsg3LaCvK+0080ZCpYCKCLZbx9mz00Yw7Al+xMYywa2d/PuXyz0nVzUUogKaga1Cr/R6aQH/PG8fGw13epIMXcgPOL0bFJPT+uMNxBoEkwawQ1Lkfz73e448ps39d7rOANj2M5PgvI2+a2WMV11UQyz9sbX5BST5YM6BbesC7rnMyzblDqAtEVf/XEy9arAr35wIR5Ync3Ttk8nUmX6VMzq7YaouM0xjFW
 B86d6jaD
 XRndKzp0y1hf/KF6GdpJ9aX59QkYYQVOY3Ym/qQRiDskwI5X+ycJZIUhvybQP3LRRHCqlJHGWK6sncQrbfgMytOPRg8/iS3mTuiZsOkqclsdkR4S8d/FQiBUuEonqNzP+M2xE232SIubrptS4YJ79XtrSFUSV8bRl6LTX/++kH97oBdMik4GVbLbGOMeMTofbSXJcT7VFWVpQTWIydcU1I39YM9cDF5wqU2aQuQsQg9iK6lbob8S+aYdnkvUwt69J6g7qqk6uNQuslJMcrMlK/wUfQNzs5awdM2NpnZtKqn5KY1BSaIZvTQJenAHTCKHroZ6t3XsxI2pqiySm6lYB8pl3J2m1lGe4/ww6qjX99NQcFX9yII+u83XqFp9KwUkHPbUyOJ7dBOD4X20lOHBig9dfwp2gUX/q3exocHrgo2JRGCy3vxdbfM8Q+p3s8UTUov3Ne5vg/M0MleRsavKNY8ZQdguMPD58doLDSCxQgPrpmQE5XTGdU9ErChe6owAc+fflOKp93zrQeQMH3Wz20ByjB26wng0qXj5LYnUIlFXKJJ/1DTQBm7pzRYTiqHpPJTR7g9yg6FD49jwJKU2CKgDw1J7wsg6pzZ2T0aB+uEr7nu3G6pIZZ97d8Gau1TSDUPrBHRly+IVq/a3AwkmoRKIpa34wLkMioMpgNdUTnUxR9Y6o9Q+7Kw19u9eo+HrbRRs2nbZa79L4dQTCuCLFeHuhsl3ja7XfS8PXMXQHI0n04QtpK5gk5qA6PhNcUxSRjlCX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Separate iteration over allocated swap_info descriptors from iteration
over writable devices. Hibernation lookups require SWP_USED and
SWP_WRITEOK under swap_lock. Take a single snapshot for each flag
test, since unrelated bits in the same word can change during setup.

drain_mmlist() only needs the atomic usage count; walk every
descriptor without loading flags there. In si_swapinfo(), count
usage only for descriptors that are in use but no longer writable.

Move the live-reference warning from __swap_type_to_info() into
__swap_entry_to_info(). The iterator must inspect descriptors before
applying its flag filter, including descriptors whose device reference
is dead; entry-based lookup retains the warning.

Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swap.h     | 12 ++++----
 mm/swapfile.c | 84 +++++++++++++++++++++++++++++++++------------------
 2 files changed, 61 insertions(+), 35 deletions(-)

diff --git a/mm/swap.h b/mm/swap.h
index bcba3196bfff..ebb14df4b31c 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -106,16 +106,16 @@ static inline unsigned int swp_cluster_offset(swp_entry_t entry)
  */
 static inline struct swap_info_struct *__swap_type_to_info(int type)
 {
-	struct swap_info_struct *si;
-
-	si = READ_ONCE(swap_info[type]); /* rcu_dereference() */
-	VM_WARN_ON_ONCE(percpu_ref_is_zero(&si->users)); /* race with swapoff */
-	return si;
+	return READ_ONCE(swap_info[type]); /* rcu_dereference() */
 }
 
 static inline struct swap_info_struct *__swap_entry_to_info(swp_entry_t entry)
 {
-	return __swap_type_to_info(swp_type(entry));
+	struct swap_info_struct *si;
+
+	si = __swap_type_to_info(swp_type(entry)); /* rcu_dereference() */
+	VM_WARN_ON_ONCE(percpu_ref_is_zero(&si->users)); /* race with swapoff */
+	return si;
 }
 
 static inline struct swap_cluster_info *__swap_offset_to_cluster(
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 46f7eebfce2d..f1eec98a8ad4 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -106,6 +106,41 @@ static DEFINE_SPINLOCK(swap_avail_lock);
 
 struct swap_info_struct *swap_info[MAX_SWAPFILES];
 
+static inline struct swap_info_struct *__swap_iter(int *i, unsigned long flag)
+{
+	int _i = *i;
+
+	lockdep_assert_held(&swap_lock);
+	while (_i < nr_swapfiles) {
+		struct swap_info_struct *si = __swap_type_to_info(_i++);
+
+		if (unlikely(!si))
+			continue;
+		if (flag && (READ_ONCE(si->flags) & flag) != flag)
+			continue;
+		*i = _i;
+		return si;
+	}
+	*i = _i;
+	return NULL;
+}
+
+#define __for_each_swap_dev_flag(si, flag)		\
+	for (int __i = 0; ((si) = __swap_iter(&__i, flag));)
+
+/*
+ * for_each_swap_dev - iterate over all allocated swap descriptors
+ * @si: the iterator
+ *
+ * Visits all allocated swap_info descriptors, including unused ones.
+ *
+ * Context: The caller must hold swap_lock. The lock may be dropped during
+ * the loop body but must be re-acquired before the next iteration.
+ */
+#define for_each_swap_dev(si) __for_each_swap_dev_flag(si, 0)
+#define for_each_avail_swap_dev(si) \
+	__for_each_swap_dev_flag(si, SWP_USED | SWP_WRITEOK)
+
 static struct kmem_cache *swap_table_cachep;
 
 /* Protects si->swap_file for /proc/swaps usage */
@@ -2283,26 +2318,18 @@ void swap_free_hibernation_slot(swp_entry_t entry)
 
 static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 {
-	int type;
-
-	lockdep_assert_held(&swap_lock);
+	struct swap_info_struct *si;
 
 	if (!device)
 		return -EINVAL;
 
-	for (type = 0; type < nr_swapfiles; type++) {
-		struct swap_info_struct *sis = swap_info[type];
-
-		if (!(sis->flags & SWP_WRITEOK))
-			continue;
-
-		if (device == sis->bdev->bd_dev) {
-			struct swap_extent *se = first_se(sis);
-
-			if (se->start_block == offset)
-				return type;
+	for_each_avail_swap_dev(si) {
+		if (device == si->bdev->bd_dev) {
+			if (first_se(si)->start_block == offset)
+				return si->type;
 		}
 	}
+
 	return -ENODEV;
 }
 
@@ -2469,16 +2496,13 @@ int find_hibernation_swap_type(dev_t device, sector_t offset)
 
 int find_first_swap(dev_t *device)
 {
-	int type, ret = -ENODEV;
+	int ret = -ENODEV;
+	struct swap_info_struct *si;
 
 	spin_lock(&swap_lock);
-	for (type = 0; type < nr_swapfiles; type++) {
-		struct swap_info_struct *sis = swap_info[type];
-
-		if (!(sis->flags & SWP_WRITEOK))
-			continue;
-		*device = sis->bdev->bd_dev;
-		ret = type;
+	for_each_avail_swap_dev(si) {
+		*device = si->bdev->bd_dev;
+		ret = si->type;
 		break;
 	}
 	spin_unlock(&swap_lock);
@@ -2995,12 +3019,14 @@ static int try_to_unuse(unsigned int type)
  */
 static void drain_mmlist(void)
 {
+	struct swap_info_struct *si;
 	struct list_head *p, *next;
-	unsigned int type;
 
-	for (type = 0; type < nr_swapfiles; type++)
-		if (swap_usage_in_pages(swap_info[type]))
+	for_each_swap_dev(si) {
+		if (swap_usage_in_pages(si))
 			return;
+	}
+
 	spin_lock(&mmlist_lock);
 	list_for_each_safe(p, next, &init_mm.mmlist)
 		list_del_init(p);
@@ -3995,14 +4021,14 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 
 void si_swapinfo(struct sysinfo *val)
 {
-	unsigned int type;
+	struct swap_info_struct *si;
 	unsigned long nr_to_be_unused = 0;
 
 	spin_lock(&swap_lock);
-	for (type = 0; type < nr_swapfiles; type++) {
-		struct swap_info_struct *si = swap_info[type];
+	for_each_swap_dev(si) {
+		unsigned long flags = READ_ONCE(si->flags);
 
-		if ((si->flags & SWP_USED) && !(si->flags & SWP_WRITEOK))
+		if ((flags & (SWP_USED | SWP_WRITEOK)) == SWP_USED)
 			nr_to_be_unused += swap_usage_in_pages(si);
 	}
 	val->freeswap = atomic_long_read(&nr_swap_pages) + nr_to_be_unused;


