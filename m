Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EBA34606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHYj0X6C
Received: by kanga.kvack.org (Postfix)
	id 18A726B05B8; Thu,  3 Dec 2026 10:25:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13B656B05B9; Thu,  3 Dec 2026 10:25:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 02A2E6B05BB; Thu,  3 Dec 2026 10:25:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CFF996B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:25:07 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0BFA21C3897
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:07 +0000 (UTC)
X-FDA: 85503045054.11.1B3AE30
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3A1251C0014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:05 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iHYj0X6C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311505;
	b=FEWOrxLDRMx2JvacOxgx11ovbMyHEe39Zwk9bb5ez/wAHDTNHqE/LWzo+P5sNfpxy47uA/
	7r+JcrFZ+GqbAD0YLNe7QnRG7qJnNME3lo6MhecYbIoP/LEdTBGSNt/NS3fNKLE8Pme3zt
	b1H9a6WnetgeXActi4OPyFPYFupnx2w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311505;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cVFCsFyChb+eqTTz5r3DGXQklrbnyRsFWj/R2s1BbKM=;
	b=nrXIz+5ZtnTpGfofbzJ20nPfUztLDCwwS3nGcpMKyrF/c0GnLqTstfcicpQwI5MrIoL7z3
	ytBE7l4LnokhlITjiSPZjqKSDmZvWYObehnFATyDToGu7fUWUgg0Zk9FU806UC/W9AUGdu
	oitDsDW8FhBr+0jULFwjUI1QaS69C2I=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iHYj0X6C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A3E04427D;
	Thu,  3 Dec 2026 15:25:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A0F1F0089A;
	Thu,  3 Dec 2026 15:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311503;
	bh=cVFCsFyChb+eqTTz5r3DGXQklrbnyRsFWj/R2s1BbKM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iHYj0X6C/ubdEsSdNGoA6769r2MsyE3O9Fs3YrFwvL2Osqt9Olv1oice45PP2kvel
	 lvLgursJgIrFyyQ9lcfdGFNDkcE5dWIXa46VHejhNzN+g2aDPaD71QbxIhZXZCsi1F
	 V5MH5Lh+eLEzavcHVDQ6zgLDFJYf9sfBTojhekhdGM8RhsPK45PjeiNGNGWPC2gnZR
	 ZCJwk/bMhwhpLL0DV9dxgYMB8wwrLgwX68fXL6CCGNZIetIuE4fK3g2dFvoF4qqZUZ
	 c2smoIY0Wsdh3HRVLBNOJbRHg/f+6cW2PO/XqV4/Ic3MwtV11RNEbjq7qtMxLcEjJ7
	 shNmZt8enzIAQ==
Message-ID: <7912d344-a882-4e95-8a39-a1c20401f024@kernel.org>
Date: Thu, 3 Dec 2026 16:24:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] userfaultfd: mark zero pages moved by UFFDIO_MOVE
 soft-dirty
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
 <20261202-fixes-uffd-sashiko-v1-2-a6f5a874334a@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-2-a6f5a874334a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3A1251C0014
X-Stat-Signature: enjambr41sjaogacgg9pphreijqdz1ia
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796311505-884679
X-HE-Meta: U2FsdGVkX18yU65lVvVFqJ/fLDnSS0VuiqdY1x/0+Tt0Sl5oIUlFvqgQb4nqX9eAKeDY0ye7usZcqTKJYPNsHifKSlq+2o5ibjlt2g5P15vU9/PIQNaG6yn8HHZ/weNXSFybGPCX31HIM9YkplM5cBV/8wMKTPG7MqlOm34wTxJFi/A4g3DNXoO3yV44YdvLIPYSEbYPKU3Xg4EBrRRw7xPRT+5jtAM4Lwst1BLQKMxcLjPmugwTcjJgMxZeIDt3wMeXBmD9EL0JVhflh0dxmmcXqNRn4Etl8yi1aO5H2vucbmceEdHhlQerOsoPJ3xMiQCAigNZbMMIxQli+yJXVSmWZ5+/VDM4PfJuomEGSbLuscfey7C2S23j64TloLYgnuJJmd3K5FK7gVz6wUdmiZEwIoLZwWjo8nH7T8e7LBRUjH2wEms/iB4Sz76SZOrvscqeVW99TRgrolVTvAd6lokBgrP466rNE2JiRh+ZtlF/HCftL/qfRiYfnkKpVCgbRsahfkFJMETimrwEYfmudGOZy7etBSjGLGoFNdiaxCdlEyxs4fmffTzRvC99TIwPlElnZhoB74/q2KR0XIwk0L9uh8VMiIYz4nRzIt1JKPUOs2HXOwtnvEV4LPAHm0EpWJ1khBKGKnA0rxFrMtVNVivn128muPIj8JQ92nndpFg4h01e2d9gNHFYK3OaFkOOl1upNkXKlOtGRS42d51xijkK4nAJxV48AzQx+UL9YtvDthnlW1LcoVwWnu3ax9InPhi55zva/7Rb8hSmXkluUItmwTRFBDFTBab01brLrqfies7DoKEsww8Vh0DUkFiLJG9eKFZ/AyntiM0T86M2S2xXqZM4JOxPmJQD99boxteG6CXGw66RqG3yMylS/Gw1osOofkZPCiCG8ITXQY4V6ZsQhP4bCwJTzC35bfw+OP1jcKnznWL6aiX/tjpkQw+swJwKED9TKIoE4C5TDMa
 Ayf0vGvT
 Rc/qMmGTxu78Lacvv+mgLofQdPnOAYethQudM9QUeGXoHFvE24teApFpSGif/nzPlLagKy7QTI4KniNx/Uvl+kPWwSCaqTSI/ijbQ1a2ugq8+WLbMye76u5RxDvT8/wBZ6+SRuuaf4Of8HP+dkFUjz3IulCXRvZBTSIOi1uEi/Zk+DDzkx9t2u5//HyMbRyizHvzMPMpzV7w0VV7H90G7vNh2z+az3rpTW6NOufpkgK0K2+yHI2u2lAfOoxOBswvOgcS9VFR4gqH9t+sEVTqtAaXpiOo5vm5HCxs60+8IX9x4SW94K1hZQJwsAPeT+/5xJBNFKA2w4kH8Qtoe4O2hDSSVO4xKjm2uxS8SZqmX/0rC9shI4K2JQzAaUluXww59mQk6ePuJq3SBaZl3ysQueZzlTImpIkUaI7j2rAKfoQNJH2I7bcOl/IYe2irTlnF2vAujeOB17xbG9/R98CUdN3bWWpaQnhdX+xaG8NA0aGBU4DpPUzxm3ckAEmo3KPyc7nDsyVTCwMWwnz46BIXgYSI85CuEb1D1EP9adrhaYnkTh1XZ0Y2WhRGcg6zvAgxjFSHOQKbaU17Iuf3e0wiQAun2Q0LI1QmkQwyj9xihACcaNIo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 19:20, Mike Rapoport (Microsoft) wrote:
> Commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for both
> present and swap pte") made UFFDIO_MOVE set the soft-dirty bit on moved
> PTEs, like mremap() does, so that soft-dirty trackers such as CRIU notice
> the move.
> 
> It missed move_zeropage_pte(), so a zero page moved by UFFDIO_MOVE is not
> marked soft-dirty.
> 
> Mark the moved zero page PTE soft-dirty as well.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-0c1c66e4-231d-4567-a40c-42243a875a5d
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

