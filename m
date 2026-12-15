Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0737A606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq2wAo5n
Received: by kanga.kvack.org (Postfix)
	id 1B8566B05B7; Tue, 15 Dec 2026 10:48:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18F8C6B05B8; Tue, 15 Dec 2026 10:48:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CCBC6B05B9; Tue, 15 Dec 2026 10:48:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E1D9B6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:48:14 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id ECEFDA83D2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:48:12 +0000 (UTC)
X-FDA: 85546648824.13.E9BD3EA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 317CE180004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:48:11 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sq2wAo5n;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797349691;
	b=xfdETcSWl8iydKls6L+RU0y3fgxZbzYxmNMDuZG+Nt6yNv3weE6vQ09/qaN1gzXjL4oevo
	oxlKYqy/tnpAeLbmKe79WP2Ez2mdPB319R8QMuaDdmukAD/vsYYcApw92hwnUPsvLU81Kv
	KXh/BwSRsZSmSBym6b0XrwiFrb1IVGg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797349691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3DIHN1+E5SwMhBEBCHmK8fxNgfO7Lu92nTEHQjdggw8=;
	b=qQN5slZapTsBe5/Z5vf82yWlJ7JzCX1H2v+fBBKOXePZcXQw2zk/XdJg82H8adfY//YQqL
	l63U4jVFViAwniRZXli/nImMWAaC7xfRoHChkI/51zWAEgWypBaUvNenwLQfsbnwcuiiCw
	qfxZy//wae5vbHUo7MUgBvX/5MnMfWQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sq2wAo5n;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7A1E2416EF;
	Tue, 15 Dec 2026 15:48:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EE551F00936;
	Tue, 15 Dec 2026 15:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349690;
	bh=3DIHN1+E5SwMhBEBCHmK8fxNgfO7Lu92nTEHQjdggw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Sq2wAo5nfsK9iCs5pFs0xQ/sapqFFz/NAfOzwTpGxsQTyvTwEEUtl0hiYzxwfo1BE
	 jyBs4ABVwxiD52mdFtepcLfpvTYlGANYZGmdVQoJDEW6f1qcMg7KoZocrChhE0l15/
	 Jq3Dy1R+dCYl6GT5RDM9Tddk72j7Elv0SxCjepARgCXH2cJWiWnagx8ARYYKNa88ps
	 zRVtngM/0ZSRuS3H6fY9vAK7fJ7tuM7AQN6xFU4/Lqiluz/n66/JzH0UFb4jAXgSHp
	 dyEmlUFJPCO9byXD93wWkJ6LY2xoba0UJnSYsHR9O8LIk0hpDwk+uWN/ObTa8H8xr5
	 SKdPiASk+7Ivg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 15:47:37 +0000
Subject: [PATCH 3/4] mm/madvise: don't hold zapped pages over a uffd wait
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-some-more-ai-fixes-v1-3-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1237; i=ljs@kernel.org;
 h=from:subject:message-id; bh=b7kjpi7t8Th2wLPSNJtv1SV8VoalLhudDyVharliabs=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVE2Uj81ytmp+emO7kvm5b//1PXsrf37HP2pRmFljvW
 hMUvPFvRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACZy+z8jw8E1Gqusu8+f/rbL
 NaCH4duClg+CT1IElAXkw95N33Kq9xwjw8JNvewGD86e3PfeT2j9OtNTC4ouzsipKrlaKcP8p4z
 nNzcA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 317CE180004
X-Stat-Signature: gqjnafmtcwdx77mxirmw7wk5bx1uawxa
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797349691-523493
X-HE-Meta: U2FsdGVkX1+VcInzoLy4ASm4XyyYNq/yK9RsABmJsSmyXQLkSPvFuD+EkDxKRauOwwswCObqZMNus1YMYB55jspRamrTrOTjV+7C0k0xk+a7wbpBmugm3q+LmpOnpdafEw4Wj3si4jtqZgrB2jkdyPWxgivbt74s310jCKIFXL0legHx9Q161LCUGgLknagdjDd3VFRDVyQRsA0IkXDPAgCC1LZ7Jt08ZAHK+FGqLm2iTJzzdTKKWi2+9nDkfmdNXc9wA5Jcun1BtmOm1MHYf3vkAE7TuTc5fHdHRLCoatBM4xCd3aAl6AzJ0dYOTLHBtlTzPM8qoRGzlmgABVHgumZV5zkDexOEzTkyHTPf3gQTbe41YKgpwfM8F9PA3CYvd4YUnGkn3O81K8FnP4Xc0g0jJBWapJNjCDxsEF/Pp+SP4S6YbyFhjdgNr4sm+LMRtnU6XEUBqP0VsgDuQ/w3XunD1E8s5FxnjrumoDGU+k6DpZ6gaxHf7l8EkHJN+CenuJcLhlebFAacGuXSH3BMphNTLpFKANBh0koFizH9qJmMAzXlIEdpf3Qay8XJkMImfDhYz7pw7vSz+Bk0j6XKldYdP/E46uwnjy6HYRn90lOhxfyLWEbG1u6M5rBVcOQtWDgW8uaqx4lPvb42afvNtcXP1N31g3f9W04ELDIOsqE7yKlhP273Dv54bM1Odiw5/YTynys7u1drp/bSF2k1FbnrBr76u34SRc5CutYEy5XApiNTm07svnvWN6TRKi+hMc2vyIfTSqSSgKmnALVySKWpqalce4+tN8PYKRmI/Ch3WLu4ZJn/r8p93p9Q9TewY2DGilpaOdag0OFtSk9IS4YFlVf2cszQ2Lw1E2pV2x2sp3oivqnTt6WqJluFrCLAUAsqlHMGQS0/P8YY5AsV9mYm/qEZo1n7DGQ17gkDTK2hoW8LDznhH0ZkATDQGWCCUbwVeSEIs18g9avz4lF
 M7CIfW4o
 CxiwruE7tqYLkShvIQdtCEjoiBvudYx2iLzA+scpZvVviVnPpqEOXfBSXWDXc72HHPAkpAeoMWigD/XRQOFNeZIrt5FXt85xZSGotViUP1d8ggLhUGwqTqhfx6d2hEfFBdqQwBa3B5Y81baNv7j4w/YpcUW9VIlPxU+Ju6fa+ZEgkAyq9LfB/VPfz1mC/KmHQr+xKhGm/dvM4iYALW0f8MIp7mUd7fQygKNbKA/JeAmvuCgkCQHvu/Q9ePx7u94n0chiWPveQspgcyNBJxG1hkP6G8JQzhEEr9H/bd3VmTQGi0XQBQLAo+fBNhUumr8kPxeI50YKSnep0AlLza3Q3TS7oYlu8T2QLAsxm3dgDgEx3aQyd1Pvkl6taaE1VwHvWAEmp6PD2/ocFo349WfDBO6fZccSb+tK9m2fr0REzIyogE+5Ngz+ci8LRjmcWTPJtDDBo0LKkOl6rEQKJHFJRwHSyMyIJD0M3rirE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

madvise() opens one mmu_gather for the whole call, so pages zapped from
earlier VMAs can still be batched in it when MADV_DONTNEED or MADV_FREE
reaches a VMA whose userfaultfd has UFFD_FEATURE_EVENT_REMOVE set.

userfaultfd_remove() then drops the mmap lock and sleeps until the
monitor reads the event, and until then those pages are not freed.

Flush the gather before calling userfaultfd_remove() on a uffd-armed VMA.

Fixes: 43c4cfde7e37 ("mm/madvise: batch tlb flushes for MADV_DONTNEED[_LOCKED]")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/madvise.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/madvise.c b/mm/madvise.c
index ebb4ce7daf6c..d59d1ef7581c 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -929,6 +929,10 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
 	if (range->start == range->end)
 		return 0;
 
+	/* Don't hold on to zapped pages while waiting on the uffd monitor. */
+	if (userfaultfd_armed(madv_behavior->vma))
+		tlb_flush_mmu(madv_behavior->tlb);
+
 	if (!userfaultfd_remove(madv_behavior->vma, range->start, range->end)) {
 		struct vm_area_struct *vma;
 

-- 
2.56.1


