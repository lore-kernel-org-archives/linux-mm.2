Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80D02606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIeMzAtJ
Received: by kanga.kvack.org (Postfix)
	id 6ED086B05BC; Mon, 21 Dec 2026 21:51:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C3E86B05BD; Mon, 21 Dec 2026 21:51:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B2E56B05BE; Mon, 21 Dec 2026 21:51:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 09CB56B05BC
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:28 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6B8241A01AF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:27 +0000 (UTC)
X-FDA: 85570093014.19.0EF4B09
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	by imf29.hostedemail.com (Postfix) with ESMTP id 90D04120006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:25 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VIeMzAtJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907885;
	b=2CUD4B+5l4+DTzLVfuGwXje8mBuJuShw78274BUHGuiRgQsWf7HqX80/8+HOIJMNHNvZ1N
	kq/ge2DtZj+JBvjvn46FAqDpS5j3hPHL+HApDP9dEYTyGCkcrSUmo25MKEiV3brIFzbT5+
	AraEt8Xa8GEhWVqoSFYEBWIocE4trMM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+6w8LCelVVX5A3xSY148+KnSRUHcnh8iExgM93pT+gk=;
	b=oehYAXXND+H4VQ0ZkDV1773TkESeJadylDmQ3zJYcEC8yoMqolGLhT39t5V1p0vVlUv/49
	ilnEQyxQXebPbS0LXVjqQqpjfIVYNjVxeBN5lWl7wru9UNRpzoBG5zilcao9Kuo3BA0OLS
	Xlmqq9GSzatCw6B5EP38LnN54SjPkCI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VIeMzAtJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso235225b3a.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907884; x=1798512684; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+6w8LCelVVX5A3xSY148+KnSRUHcnh8iExgM93pT+gk=;
        b=VIeMzAtJ1jiYVqktrD303yKuiDrutTSEA5DowbQcT2Wi13SqdnkU8lssZtl0ro00Db
         cPfXfo7JHkjhPxy2HB+ziuLflQxhIPagy6EBvJonhmJfq8o23wlmU0EuDMuebJmgzsPk
         OwQjJM5F/PV6bKXo/FBGhc+6E+jcMbp3jove1f278oEfMn4ulJSswg8M/hQGVljCNQ/7
         Gtqd03PHffX+kdE98l8UNHUAsDs454Bqbam8X6f83ZLF3Hd48g4U+zRNrKt99XFcoPRv
         7YKskFvxUlMoEa67ZIUcoaPGuSpK2W2aSxOfNPZMuCYybAnx3wCRL+jDi+xEdFzltDeA
         ykNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907884; x=1798512684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6w8LCelVVX5A3xSY148+KnSRUHcnh8iExgM93pT+gk=;
        b=JKNlNXJZUwd5hzYYsMcju3klCn4erObIyB3+lzuOmwla3tptMD6/ij9yATijMm7l2y
         ut5M+G0znSmHjzPMmh/45Yce8XJBmPnyI7yWA//McuZO3iRFL4gfAod88OJFTyxvIniV
         N/35KweQ1HStxIcb7xFnlDcsPs1QP420Fm6kqwsrDAWyuERX0RRGpK4H+WuotjHn5dv9
         TeTWs0GQHJ+7i084RLseNhYkvQqiD2+KIWuS9mshDL7ywAQPzehuXA8wsoSAIZSTQYFl
         udtZR03y6209z8BcIosGWgEVv6q3fakjk8JL1G2fnPautljYpjsY2oM1aruailNsyOxD
         8+Cw==
X-Gm-Message-State: AB4q+uGjxsrRvo2tlIv3fhlC9mTLfm9jrb1frz4FpDZ9Bkakj3TmaUMz
	aKMUraD8Asa6GmBjyt5gLAAj5SfsrGA6/TEl+CTpNGM54UXZaollipeqZIvSNSZNzlM=
X-Gm-Gg: AZFdTZeNF14LOfJjLPZyrlxZs0j+aLMiHeBrd4tIBGzT68lTbNXQQIDPJi0M0n6YHhq
	nho2udo+S0O70V8W4ywKwPnDz1HjQcT1Rz7XJfAPVJAlxoKt9oAnKDOt/takujYO8rknGxz8QlP
	s4KOPVvZ6Z9MOqa0enVRddt0EFeqJx1jMmQP5LxGsFDXWdF6UGLvPUpArUckf9jpPtEQOD+W3Ja
	sMdA9JasYmkiuif059/DYwlSZuYS6cnr817rij18e2Ldzs40NguX+4Y6AYVmlYfiiXRSCyNgWhM
	AWYfvE3VQt2lTBIFZoo6K9Dfn6k8YRa5mRth99WxV/D2kMdOLz/ZD5yi0f0ycg8MzKehYKLDHVp
	biv8yIM4+nNhx2k5YoYhr9fsVuxSJ9YFM6jpMwv4d+P3fQV1v71z+fZdTUXt3YOcVdZKOlU9N41
	3yicgzNSYCMEktkaw+VGil78mOM9xJkboAXbRyMcKCtd8t6Q0DD9IfVo7NBJ4Emi4i2HwTSEFds
	lZ6+3SvgcQMWrz0vot97w+gbaxSa5YDh4sCIfHNrDkPJIG5o0T+EUDwGfwvuoNAyXZNJt6q0042
	J0hwMQRqRPL/7XUgL/N44dSaFVyyC98vyqjI8PFaC5E3pWXPDECVw5xU5ioZ7IRpQqYkzM9IjVf
	DlFj8EPKOBP+rP1qLkA0jwN8/TpA2
X-Received: by 2002:a05:6a00:4144:b0:899:67fe:3c52 with SMTP id d2e1a72fcca58-8f274c6bb79mr543592b3a.15.1797907884283;
        Mon, 21 Dec 2026 18:51:24 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:24 -0800 (PST)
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
Subject: [PATCH v6 03/15] mm/swap: extract swap_device_enable() and swap_device_disable()
Date: Tue, 22 Dec 2026 10:50:43 +0800
Message-ID: <20261222102026.16f384397572-4-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 90D04120006
X-Stat-Signature: sctdgojnyiwrfr1xw8cpu3gikg7zxdhd
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797907885-398936
X-HE-Meta: U2FsdGVkX1/Y4i1v0bL2vvx/Wf65gqvdbrE61dn7hxfuez9yVYqxe/sTK19dkS7perIu266+XqVOuL3+T9hmtybBTcHCrghfnmKpv8sw8P4SWsXnL4w/VoTPPH5TLKNv5qew0qY9F23IjakcVqOkdvhn0SNttpTVwA6kfhednYnahyfaKtKgBMKY6uBO0r70snxBHGVJ7EhBzGu5scI1BhWS9HY33rJqbGVLnesCOanljbPt0jdVHnYqiLKw2H4s4QD70VEIy3eO2CoTiylzUWSQ/FUqKneEsfQ+kig8aaEDWrL+tdYcCat+Rg/9WyfsWC9Xjc9NMXz7MVDgubBI+jok0toQEDe+3/u88morhuJOAyFpAjvBHKEmy1SvChYNw7zgodrxZM1Oj6wFzPBKReF6InheVcc3OT4Ok229hLFSJwafCFzQE4RaoDTZghs2biS1+7btvv1ts9p32OM/PQy1DKqYFjl+tjAH1pI17T0US44IKO8qayDQZkjA1SvmMAQ58BA7OYQxTkZ0jaGCmDti8x4upBVEW0yfud/EBR8xeDnZ9jFHBwT6xPWF3wh4DUP6QXrFmHOjeGZfAsvwjdu0itwMbHjnIS0yjIMPK73lkKenlR8ujF/pRv4bApG2/QgiFkHdeNjDoIEDzHCzEBQEyWFR6EJcZUZtM+ajudDIvRqjVfasunvjVBdokD3llupGSbUjTRLRiy/nREuDXOJhvFrqGF+vkP4ayzXgTJPzCwKHIWKrxUHru9c7B6qHV2a1KzYiuLpDpYmWzabTOIP80F8ZavoqKtEwyosP72eCu/VsR3JRR4JaSONJNRQGblwEuc2ZJhG4f9YG2MUdtf7K0el26K4fYW73dV39Prfwhm3qBDxNNzbj5uPXLuvsIzD11JnXmBJEnYTKBRqgzUNkjaWAH80s6tyFX2ioRI5aFCkROmrszSUcvfcdAkZK7ESMhk7FkqGAYkoI0+y
 H6I4B3tC
 dQpGl8IMZ3dhcAJ7xP9B1p2rVdhKgxP6kavTVueb8GThmjY2ZrbRcUglyf5nFzSPESTBtqtyIZvx7mjN23ImE00KzVmN1axclOv6rsDIGHFAMF83jUmgJGe/8XVCn1oJRDSFXU89HJ0ryaAKBevEd44pTjeSQokwg5zQP9EhBSclAvlLx1nlb9zJ+kZX7HXDEjFvABgcrF8qYFfbh4jMwAyqntth3PyBVIcMR+7iT55bxv1e8EJaDZu4qQ8sfCFaTTTEb3bsYqr37LDpZ2BsXjBftJKLD2+2qnGH0HdA92Fh7owj0JPMxYg2E6NdngtPt54/l5e1AzZw4a7+6eaPTI7FR35p1FgQkALMdrzDYWAuheXxCMz2jVU1IvEtFbhtvoDHBJeaUXI8uSpGvAxJQpSPQW/FLZmh02+KmBdeNET+QCh7Ga/LYg2gZ9zHP1w8if71b+cU4+8hqIEqFwA0Yu2Cc6HVj2/207umur7J2cYMb4A416ndCsiUmkRy5gPSjHoaa5UQBY3pcW8y9JPpJiTXKY6iLfaIGghmx0ETEiqaY4pXzzSNvIKnsjQ18AMvy/BRKz46w9weF8awN7JsFhVVlshQWfzDTTwO7YcL74xYO4nDFRFFm8XeCfW3TBeAesA0zyeAZDiBcJOaXmIxwW2zBLdBvMPUk8W1JdP5PorgB4ER6zz/+kVNl0GgmaJtur+zk/gDkOgdQt8Emloyy3LQDL/Y7EeUlf5U6x6XuY5ScNXubbEZ3QW8CwsFlu2Wgk1jl/GctNGSlwlezPPRjkUExETODOddw97ljLCuUmfSUwIHpouho8r9aTQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Introduce swap_device_enable() and swap_device_disable().

Both swapon and a failed swapoff make the device writable. Resurrect
si->users in swapon before calling the common helper. On rollback the
reference is still live because try_to_unuse() failed before
percpu_ref_kill().

Preserve the existing swap_lock critical section across mapping lookup,
hibernation checks and the disable transition. Drain cluster allocators
after dropping swap_lock, retaining the device-identity protection
without holding swap_lock over all cluster locks.

Keep the existing cleanup path for the temporary file opened by
swapoff. As Chris Li suggested, leave the locking changes for a
separate patch.

No functional change.

Suggested-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 147 ++++++++++++++++++++++----------------------------
 1 file changed, 63 insertions(+), 84 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 940ec5e4ef9a..ad694890359c 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1415,14 +1415,7 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 {
 	if (!percpu_ref_tryget_live(&si->users))
 		return false;
-	/*
-	 * Guarantee the si->users are checked before accessing other
-	 * fields of swap_info_struct, and si->flags (SWP_WRITEOK) is
-	 * up to dated.
-	 *
-	 * Paired with the spin_unlock() after setup_swap_info() in
-	 * enable_swap_info(), and smp_wmb() in swapoff.
-	 */
+	/* Order the live reference check before subsequent loads from si. */
 	smp_rmb();
 	return true;
 }
@@ -3141,58 +3134,79 @@ static int setup_swap_extents(struct swap_info_struct *sis,
 	return generic_swapfile_activate(sis, swap_file, span);
 }
 
-static void _enable_swap_info(struct swap_info_struct *si)
+/*
+ * Mark a fully initialized swap device writable and expose it to the
+ * allocator. si->users must already be live.
+ */
+static void swap_device_enable(struct swap_info_struct *si)
 {
+	spin_lock(&swap_lock);
+	spin_lock(&si->lock);
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
-
-	assert_spin_locked(&swap_lock);
-
 	plist_add(&si->list, &swap_active_head);
-
 	/* Add back to available list */
 	add_to_avail_list(si, true);
-}
-
-/*
- * Called after the swap device is ready, resurrect its percpu ref, it's now
- * safe to reference it. Add it to the list to expose it to the allocator.
- */
-static void enable_swap_info(struct swap_info_struct *si)
-{
-	percpu_ref_resurrect(&si->users);
-	spin_lock(&swap_lock);
-	spin_lock(&si->lock);
-	_enable_swap_info(si);
 	spin_unlock(&si->lock);
 	spin_unlock(&swap_lock);
 }
 
-static void reinsert_swap_info(struct swap_info_struct *si)
+static int swap_device_disable(struct address_space *mapping,
+			       struct swap_info_struct **swap_info)
 {
+	struct swap_info_struct *si;
+	struct swap_cluster_info *ci;
+	unsigned long offset, end;
+	int err = -EINVAL;
+
 	spin_lock(&swap_lock);
+	plist_for_each_entry(si, &swap_active_head, list) {
+		if ((si->flags & SWP_WRITEOK) &&
+		    si->swap_file->f_mapping == mapping) {
+			err = 0;
+			break;
+		}
+	}
+	if (err)
+		goto unlock;
+
+	/* Refuse swapoff while the device is pinned for hibernation */
+	if (si->flags & SWP_HIBERNATION) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
+	if (security_vm_enough_memory_mm(current->mm, si->pages)) {
+		err = -ENOMEM;
+		goto unlock;
+	}
+	vm_unacct_memory(si->pages);
+
 	spin_lock(&si->lock);
-	_enable_swap_info(si);
+	del_from_avail_list(si, true);
+	plist_del(&si->list, &swap_active_head);
+	atomic_long_sub(si->pages, &nr_swap_pages);
+	total_swap_pages -= si->pages;
 	spin_unlock(&si->lock);
-	spin_unlock(&swap_lock);
-}
 
-/*
- * Called after clearing SWP_WRITEOK, ensures cluster_alloc_range
- * see the updated flags, so there will be no more allocations.
- */
-static void wait_for_allocation(struct swap_info_struct *si)
-{
-	unsigned long offset;
-	unsigned long end = ALIGN(si->max, SWAPFILE_CLUSTER);
-	struct swap_cluster_info *ci;
+	end = ALIGN(si->max, SWAPFILE_CLUSTER);
+unlock:
+	spin_unlock(&swap_lock);
+	if (err)
+		return err;
 
+	/*
+	 * Called after clearing SWP_WRITEOK, ensures cluster_alloc_range
+	 * sees the updated flags, so there will be no more allocations.
+	 */
 	BUG_ON(si->flags & SWP_WRITEOK);
-
 	for (offset = 0; offset < end; offset += SWAPFILE_CLUSTER) {
 		ci = swap_cluster_lock(si, offset);
 		swap_cluster_unlock(ci);
 	}
+
+	*swap_info = si;
+	return 0;
 }
 
 static void free_swap_cluster_info(struct swap_cluster_info *cluster_info,
@@ -3246,7 +3260,7 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	struct address_space *mapping;
 	struct inode *inode;
 	unsigned int maxpages;
-	int err, found = 0;
+	int err;
 
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
@@ -3259,52 +3273,17 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 		return PTR_ERR(victim);
 
 	mapping = victim->f_mapping;
-	spin_lock(&swap_lock);
-	plist_for_each_entry(p, &swap_active_head, list) {
-		if (p->flags & SWP_WRITEOK) {
-			if (p->swap_file->f_mapping == mapping) {
-				found = 1;
-				break;
-			}
-		}
-	}
-	if (!found) {
-		err = -EINVAL;
-		spin_unlock(&swap_lock);
-		goto out_dput;
-	}
-
-	/* Refuse swapoff while the device is pinned for hibernation */
-	if (p->flags & SWP_HIBERNATION) {
-		err = -EBUSY;
-		spin_unlock(&swap_lock);
-		goto out_dput;
-	}
-
-	if (!security_vm_enough_memory_mm(current->mm, p->pages))
-		vm_unacct_memory(p->pages);
-	else {
-		err = -ENOMEM;
-		spin_unlock(&swap_lock);
+	err = swap_device_disable(mapping, &p);
+	if (err)
 		goto out_dput;
-	}
-	spin_lock(&p->lock);
-	del_from_avail_list(p, true);
-	plist_del(&p->list, &swap_active_head);
-	atomic_long_sub(p->pages, &nr_swap_pages);
-	total_swap_pages -= p->pages;
-	spin_unlock(&p->lock);
-	spin_unlock(&swap_lock);
-
-	wait_for_allocation(p);
 
 	set_current_oom_origin();
 	err = try_to_unuse(p->type);
 	clear_current_oom_origin();
 
 	if (err) {
-		/* re-insert swap space back into swap_list */
-		reinsert_swap_info(p);
+		/* Re-enable the device. p->users is still live. */
+		swap_device_enable(p);
 		goto out_dput;
 	}
 
@@ -3791,9 +3770,8 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 		return -EPERM;
 
 	/*
-	 * Allocate or reuse existing !SWP_USED swap_info. The returned
-	 * si will stay in a dying status, so nothing will access its content
-	 * until enable_swap_info resurrects its percpu ref and expose it.
+	 * Allocate or reuse a swap descriptor. Keep its percpu ref dead
+	 * until the device is fully initialized.
 	 */
 	si = alloc_swap_info();
 	if (IS_ERR(si))
@@ -3960,8 +3938,9 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	si->avail_list.prio = -si->prio;
 	si->swap_file = swap_file;
 
-	/* Sets SWP_WRITEOK, resurrect the percpu ref, expose the swap device */
-	enable_swap_info(si);
+	/* Make the reference live before exposing the writable device. */
+	percpu_ref_resurrect(&si->users);
+	swap_device_enable(si);
 
 	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
 		K((unsigned long)si->pages), name->name, si->prio, nr_extents,


