Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5B96606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=az/ff/iN
Received: by kanga.kvack.org (Postfix)
	id 710B56B05B4; Mon, 14 Dec 2026 03:29:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C1456B05B5; Mon, 14 Dec 2026 03:29:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FE526B05B6; Mon, 14 Dec 2026 03:29:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EF87C6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:29:09 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 797FB402C7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:29:09 +0000 (UTC)
X-FDA: 85541913618.07.EAB4917
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 8F29440002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:29:07 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b="az/ff/iN";
	spf=pass (imf17.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236947;
	b=0hnmAdL6rp+ECI6tMZFEmevIDMLKKAykncVZFzkPZSzXiQdJnGSWZutEW7SSYt9AOPcGG3
	2F1XHy9r5aQfG/CHrKGH6iqal7y5RA1xFCG8etCW3+ueMwtKZto9Jx6QI0RX7krSjkXn4u
	WHjxBM5CwWDt+6XeZJi8dOA1/KSBBLs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:dkim-signature;
	bh=A5XRtIYMtZOWgYPkzWx2FfwBM26/xZkNjPO03zJhdGY=;
	b=PPo3GOeHDYaUPmaFgCuQMYGG0XCAkzVsruYnB/C3o+f0Vw3eyKAYacWfnheOVT4lszE3Tw
	Qj0UlkiOp2BPz2pznXk4OnNgNPR5ycx6OJWHov6kcVqzmJwvbqbjLMpva3AnFvNQ0Ra0HG
	LQGw+00Yqo5T9DmEcCTD8WtyQIXC79o=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b="az/ff/iN";
	spf=pass (imf17.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BDC0B40BC3;
	Mon, 14 Dec 2026 08:29:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 158C91F01563;
	Mon, 14 Dec 2026 08:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797236946;
	bh=A5XRtIYMtZOWgYPkzWx2FfwBM26/xZkNjPO03zJhdGY=;
	h=Subject:To:Cc:From:Date:In-Reply-To;
	b=az/ff/iNUer+0eXYoGQtbKfImp5+YmcCIMg97iIQQ/DRfOEqI9QzwDhsH7Ce9350f
	 kRFZxQIYO4lu9jVjI9W25QiIjkbLzcrFH9g/XwnDNTDGEU6ml6J/81WOxmt6VFvkks
	 lX3erCRSAowPh/oBPaxIvi0QW8zuRr6azePJYPHY=
Subject: Patch "mm/internal: define mmdrop_async() out of CONFIG_MMU guard" has been added to the 6.18-stable tree
To: Liam.Howlett@oracle.com,akpm@linux-foundation.org,gregkh@linuxfoundation.org,linux-mm@kvack.org,lorenzo.stoakes@oracle.com,sashal@kernel.org,shakeel.butt@linux.dev,sj@kernel.org,surenb@google.com,vbabka@suse.cz
Cc: <stable-commits@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 14 Dec 2026 09:28:50 +0100
In-Reply-To: <20261213220142.7760-1-sj@kernel.org>
Message-ID: <2026121450-showy-taps-db4e@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit
X-stable: commit
X-Patchwork-Hint: ignore
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8F29440002
X-Rspam-User:
X-Stat-Signature: gurdixx4deft1ckjohbz66wwi5xac4ce
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797236947-871150
X-HE-Meta: U2FsdGVkX191kWRk9WbSR+5++RzjIFClHYXTGRGpx14tlGUF9aZNUFSo2Jpn+d9D7nj7o2Dyu2LhXH8p1/PCwxp1AQ/6fGkysCFl75HJqcdhzgIasWKbQ6kaxPV15ae9aFPhlSJzFemhqbWvlZ9bdRYZ9NeRPYZXcOSNTFblCTJMg+iCrdMSTM04bkIKHBpqQod+XroIdzG4entz2v/lcvg/x/l+ZrXvZ/5ecIe+9hS5nksg+Zqw27oRCtC6dRlQT4hP4Qeraw+kVkygzYm54oEiEPvCO7vLJUH/IBgHQmzwFZWypvIP76r4+qMrAglgbCZMWKnUkLJXwulBigaUiiH/XpJ5BCaFpRuVQX5kXACmvMCqXpEDJrET1tpwVHzJV4NtQdFzUhcmSSN4MPK4TH32fME6Yb/ULRON+dNoJ1lueFP8ZRSG5ax/9QcSe6nNlazbxSP89BZj6G1vHgztlNwJjSBwzaATwhnHEkyAIsZbQX/iF5O+1wTKGzW8GNuaaaNvvCzNNsaKeZG62BIYmUVq+Y3UBmltGcHdkpDPdpyCPF5zPhzdmYZjCdEqSmLuRmfDC2bRhr368qvzTcVTA38rOc2f6rPUGF0vDcYtfdwBXROty8XV/4VWaO0P9S2Jj2fZvQbAHvTf4UNyO2BcrHNToMrp2OEc14fIziMvI/IrXIgH+MqK9eGb7baRrhVBdMhhsg6OuI5m93GbDBSvTcawSSM+L3w/wPdF5HrgZcVQ20NUHY4HoCfzbDm7+jQ/98AYsg9KnqaGndA83inrWdWb9NSVnI8st4VERlzq4PyKFzx01tdAPh2PVOEFrAGZIKgk+ovpsaqlZEHGjA7oJc2xyNXn23VPTRz64iYFu5Xl1DUmcYei+wOatKzmJeGsQN/fulSwJda56TLnU32FYJYsSk6qfF9JZ3rDVGO5AB8u2yjVlK2+USGP24s/spZQJvcJlMTbykVEu/QlYp5
 ZPWhP7wU
 Cc6aB34ms+9i2Du8vVdbvNDvw/jePkmJ5rs9AkVlrtiIWl7uVzW/6qosnwnZrjzDDllws9ZO30X6+f/CkwzRpynGqTXpKM1+nm9XhlWnnhrsV4u0kT9LWFtCvELvrz+9a2dkLRa0n/Rgw9P5DfCM1KHzUvfDOV4FwUGnn76ap74qUWncLDOTePz2UxIOZzOz51yfS7BxHNh4XMm6qErwwdkkOpt+blWGvJEzSbwzmUpfk9xbMz0jsCMnxJjtI8BlXjm5B5xhUAa77eJ1j7uEfOQaXO0a6dzP8lThqQUpuzgjt12qBuhFRHsQD1ZPTiLGKTt7by1W8P2xD0OKXkKtR2hLSKl6mJ1ITfI7Ba+03MgkMbO+endMPMmRQXXGEGPodI1RudPiKOrNzBslDWI4affWLcDCEmra4+0daTxsF9cvDyKksANT0MJYb0sKFdPjWkfFPnzL6MtQxWxJtj7lUN7jRWwlTiyEbvC6ztPN7x6qKKrahiVqoZtcrQh0HhLbFUDcQf7PXtWKluoHwQkrHyG2Vk00m0J4KoQ6upjDmSo/mRBVG05coddaR9WuPOpoSiameFtMYWreI7SEojTafTBHcUWKdp4wYEnpMy2VRBG4HHXgqyq1BQWK8WvKCCngJhia/Y7GVcKEbV66HiDLrCIJ38vlcTrMOPONUi+1MTVEO9xXfi/nqD5i36l93qXUxf5v69+4VtrWEgfG5WwNmvpTHkeSw1RfgVJfg9BW7mEWHNqwh9oNFsRTm5P5rmVGhnqaqrQkKyPCO0J5omut2MOP+9Ll5hDzXymq5LTb9YsUUijaA7pzdBRsWveSIo79baRL5h/jYWPIlcboxpE0JjXeFw2hz5zm05bnX00zwVjm8HNWb5oHr6S23ig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


This is a note to let you know that I've just added the patch titled

    mm/internal: define mmdrop_async() out of CONFIG_MMU guard

to the 6.18-stable tree which can be found at:
    http://www.kernel.org/git/?p=linux/kernel/git/stable/stable-queue.git;a=summary

The filename of the patch is:
     mm-internal-define-mmdrop_async-out-of-config_mmu-guard.patch
and it can be found in the queue-6.18 subdirectory.

If you, or anyone else, feels it should not be added to the stable tree,
please let <stable@vger.kernel.org> know about it.


From sj@kernel.org  Mon Dec 14 09:25:46 2026
From: SJ Park <sj@kernel.org>
Date: Sun, 13 Dec 2026 14:01:41 -0800
Subject: mm/internal: define mmdrop_async() out of CONFIG_MMU guard
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Cc: SJ Park <sj@kernel.org>, "Liam R. Howlett" <Liam.Howlett@oracle.com>, Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@suse.cz>, linux-kernel@vger.kernel.org, linux-mm@kvack.org
Message-ID: <20261213220142.7760-1-sj@kernel.org>

From: SJ Park <sj@kernel.org>

When commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()") is backported to 6.18.y, the tree fails to build when
CONFIG_MMU is unset, like below:

    kernel/fork.o: In function `__put_task_struct':
    fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'

Fix by putting the definition out of the CONFIG_MMU ifdef scope.

Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/mmap_lock.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -454,6 +454,7 @@ void __mm_reset_vma_seqcounts(struct mm_
 EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
 #endif /* CONFIG_PER_VMA_LOCK */
 
+#endif /* CONFIG_MMU */
 static void mmdrop_async_fn(struct work_struct *work)
 {
 	struct mm_struct *mm;
@@ -469,6 +470,7 @@ void mmdrop_async(struct mm_struct *mm)
 		schedule_work(&mm->async_put_work);
 	}
 }
+#ifdef CONFIG_MMU
 
 #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
 #include <linux/extable.h>


Patches currently in stable-queue which might be from sj@kernel.org are

queue-6.18/mm-migrate-use-migrate_info-field-instead-of-private.patch
queue-6.18/mm-internal-define-mmdrop_async-out-of-config_mmu-guard.patch

