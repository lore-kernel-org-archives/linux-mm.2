Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85A28606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAUpKNY2
Received: by kanga.kvack.org (Postfix)
	id 0EF496B05B5; Wed, 16 Dec 2026 05:30:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED16A6B05B6; Wed, 16 Dec 2026 05:30:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C87F66B05BB; Wed, 16 Dec 2026 05:30:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 537AA6B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:30:44 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D5DEB12015E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:30:43 +0000 (UTC)
X-FDA: 85549477566.11.75876FD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 270B71C0018
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:30:42 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nAUpKNY2;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797417042;
	b=wPQ9NqueT8oP4lgJisk654xP3l3EjU2Q4zMqe27kpJoI8I/ZLdWiq0wpjKIbHuhs/dk7/9
	ma3QxmnH0vc12BvMtOueaamYViHAIaJiveUi1cMC2ySTL2kd+yzk/eZ4k00m3V+VaRVIyH
	kE6/zI1i6ZlIAdOkJJBUVngf7bVJM38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797417042;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KiEUehja+AOlhTbmLF6o6jZJxTrdMrd6IkgNbseEOUM=;
	b=Sckj00UNOuL1auXFvOiaRRbR3WLrwJY9AtMKK3tDgW3Vc6rhdricRTJ7QY3a/zbCmrI35y
	gFwjUdDc1eBUjG/42spCa54yBqB88F0YtclXBuxtsRR0SkN7yWwvd+5TN5WHl9G4Mm2QW/
	VuD7QWCXv4SZOrC5SzVwmFk5mfDjIkM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nAUpKNY2;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72F7E41134;
	Wed, 16 Dec 2026 10:30:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97BF51F00936;
	Wed, 16 Dec 2026 10:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417041;
	bh=KiEUehja+AOlhTbmLF6o6jZJxTrdMrd6IkgNbseEOUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nAUpKNY2Hrr+rtf2lvw5ewAVkfQXieqTKlkY4xPgrXuYKftFT/kHv6Opg2NCJlGme
	 KCGkldedFd7sx4HkDUxHXGHwUcvhg9KAUYvi292XsaQ0+IAY8pfRF3ZsJRgiiyFvTg
	 tb9pSey8aV5BKMUUmaEtpMJjXdDzBqXhre8H/Ek/uuJcAXLi+j+jKsMfJrLhEPH30D
	 e8k/MYjUBGYEmG+ufTEnUkxq0DGPg34gx4T0jT2icxbw+OfhXHr+LxhuFbb8oodpcH
	 hkzlDY/MjkjXTNYWqp8JjHFAOMm8YGdKrW8Jg2RagVbqCEkCIBgdR7JvVSLr4hN5un
	 zx+EvPVuxQMUw==
Message-ID: <sashiko-outbox-272753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] mm/khugepaged: fix loss of mlock in
 try_collapse_pte_mapped_thp()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lance Yang" <lance.yang@linux.dev>, ziy@nvidia.com, david@kernel.org
Cc: hughd@google.com, kas@kernel.org, baolin.wang@linux.alibaba.com, liam@infradead.org, nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, usama.arif@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, oleg@redhat.com, songliubraving@fb.com, hannes@cmpxchg.org
In-Reply-To: <20261215102955.60951-3-lance.yang@linux.dev>
References: <20261215102955.60951-1-lance.yang@linux.dev>
 <20261215102955.60951-3-lance.yang@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:30:40 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 270B71C0018
X-Rspam-User:
X-Stat-Signature: te5ygs6tq6etjffn54qj5je6kjj6eqgd
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797417042-432599
X-HE-Meta: U2FsdGVkX1/IjLqtiSsImOsMQGZH2gqGQAFAt4JrzAyXGGhdjrcYrw1Uc8oGE816rTSvUAZTglsblf+NQMezEXr3PiQi0vCuPaSMl2Km7Wi4HqfLvvh/GnX59lj04uDKtZZlsS71e06FDE26Zmqvlm8nh7lS8AmYPcRPINv8tbCIgskpg0WNOffk/okb93DqMyBBiPmxiB7jp2TY/CwwKr7DOPOPR6zshdRk+H8zMdU261qRFOGEfsAs602P1wX+Z6h66IZaEU8ew3xeVMN1URnwDFxatx6OHwGOdMl2vAVvNko6qJ/JuR2Ddu5VtYw3ld/5pRRIjREBVkTKFuMn2ptxfnY9trTXOJi21ms3lY8wUICrZDTg+PirF/VTnWVB1iElD0l7AU7rrO3xI5hR03uZcI4If4ZduamSk6G4VKe3NiYNd5hcLulxFxpSQjH9U1OiYQh9AFmkpW+gkPdPPFa1pq1y2kN1RLrxinOzFxEtEDEUDWSr1wzYF5EzeR9EHFiIhV/lsV5cPm10LmmKs1F64R9YfpnbcmLCGnIQdMaYvHlip9X2/D+vTpZzZiMqqwoPHChch4uuREEem1EI9XMgtf80iAOSWLHeQ7vfy3Lnkh8S7C+2VjHNbTIyPwgahlmrjnwn4D4IURjW82p+b9x2TVRE1dNiArDn+Wuo3hhOP2nVuzSoE+LA6Jxkm7p7A6EttCvhvXdatV2dEOwrlRKD2/xlp3r/4hWfpi7Ms4tNTS6zadwiJrdkDLuI//fJUeod1nR71KuMlwKpgTQLrJ554CR75Z7cyGVhjsWVmEBjsEj3HlxE2pxZJPTuRYvh9hKybcrHD4ZPCjBxPW56wQicSqcieR9HzHbhDE2O/7HBcdLQUoWuXYPXP5TuaNPOiRaH7ywPi3VUr6Mco9zHtVnQTH45Vi+5P77o12XL0XUa1BRvC5fWgy5EzevJn9N63yCa2pZnmHW3FEyuR03
 ME96BMpv
 jb5hJV0gtSNOEn9qrp9oNIt1Eigly327/CIogrtnKvanrUQFiMW0dsEQKIejvm3a1KmBCQp5T1ta5+G85faAHSed1RAp7dd6Hedjx2xaB6O6q+KKn9IcCgQ9gY0CqVRwrRDvDBgDFqJiTIAxsqy7V7HBuTmdwUxLc6WNCCFPXPRayITvd8h560RMkmK4Y5OiRyWjpQOv2jRG9X19GgCrlAXEjGVvKqSASphgMM8bhz6qxhnDX4RiTim92xqONpusW8EyZL4Xw7Kz6xPsxeXZz7QqV2AsatHlFfovppdnGaQH55nCj2B8JNiu/Zg4Y0FjFTHDDx1LXsB9+trsVQIzF+kEyQxEIm+520gzii2aQQX9pL71v42Xlohlk+MY8Axto28VHwlBjPCck26f5vvsKxb9SMc9L1bbbDaOBva60W0coi3yIxjHu+S0WodFB1WjFDz0cMihcgqeUM9IJnPFS8cy5FuXB/UrwDy7tVGHxjWMZ8EPTePCesFklhcneo1Ey5QbkJMdkYWsFxOJtHR5ppIapMs1YOJeDXCJdUDuXlDuZUDWaYydhsYxcc8/q2UIahn3SZSmfLKbH+DEUJCxpMQl775RYE3btQa+4MMpbAvWNgMP4OX/sZMmBVavoWk2CF5qK4ZTGxXiF46aEoda0GQ+kX4UMGzFaTwlXN1aOPAnoykNFHheYyiTdelwxgFOmgRoviTTJhke9TPysKMUan3R71rek99PRyufiR6ARlg469mPbYHUhtiLcBh5Ai76nZ470Mnxp00CQMBUg5QquffW9D7bXkP6AyK3hpcGURCeitPw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: try_collapse_pte_mapped_thp() breaks multi-PMD
  MADV_COLLAPSE on mlock
- [Medium] mm: khugepaged perpetually rescans and locks mlocked
  PTE-mapped THPs
--

commit 46408aa82503e3f6bb485cd5717940a5d3ee5d4f
Author: Lance Yang <lance.yang@linux.dev>

mm/khugepaged: fix loss of mlock in try_collapse_pte_mapped_thp()

This commit makes try_collapse_pte_mapped_thp() abort during its initial
PTE walk when it encounters a present PTE in an mlocked VMA, avoiding
clearing PTEs that might not be replaced by a PMD.

> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 278ae2ce2b5a7..1e82e1a376d44 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -1929,6 +1929,13 @@ static enum scan_result try_collapse_pte_mapped_th=
p(struct mm_struct *mm, unsign
>  			goto abort;
>  		}
> =20
> +		/*
> +		 * Don't clear present PTEs in an mlocked VMA: we might not
> +		 * install a PMD (or fail to do so), losing mlock protection.
> +		 */
> +		if (vma_test_any_mask(vma, VMA_LOCKED_MASK))
> +			goto abort;

[Severity: Medium]
Should this abort return a whitelisted scan result instead of leaving
result as SCAN_FAIL?

madvise_collapse() treats SCAN_FAIL as a fatal error and exits its range
loop with -EINVAL instead of continuing to later PMDs.  In a multi-PMD
MLOCK_ONFAULT VMA where an earlier PMD has a present PTE, subsequent PMDs
with empty PTE page tables will never be visited or collapsed.

Aborting unconditionally also regresses MADV_COLLAPSE (where do_set_pmd()
previously installed the 2MB PMD and re-mlocked the folio) and uprobe
removal via __uprobe_write_opcode(), leaving mlocked PTE-mapped THPs
permanently demoted to 4KB PTEs.

[Severity: Medium]
Can this cause khugepaged to repeatedly lock and rescan mlocked PTE-mapped
THPs on every scan pass?

Because these PMDs stay PTE-mapped while khugepaged still scans mlocked
file and shmem VMAs, try_collapse_pte_mapped_thp() bypasses its
SCAN_PMD_MAPPED fast exit, acquires the exclusive folio lock via
filemap_lock_folio() and ptl, and then aborts without progress.

collapse_scan_file() charges only cc->progress++ for
SCAN_PTE_MAPPED_HUGEPAGE and collapse_single_pmd() drops mmap_lock on each
attempt, so khugepaged can repeat this folio_lock and ptl cycle across up
to ~2048 PMDs per scan interval, contending with concurrent faults and I/O.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215102955.6095=
1-1-lance.yang@linux.dev?part=3D2

