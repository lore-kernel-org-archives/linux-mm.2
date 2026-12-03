Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3EB4606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMYZUCGs
Received: by kanga.kvack.org (Postfix)
	id 71A036B05B2; Thu,  3 Dec 2026 05:56:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F0D76B05B3; Thu,  3 Dec 2026 05:56:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 608786B05B4; Thu,  3 Dec 2026 05:56:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3B0616B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:56:39 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8948616061A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:56:39 +0000 (UTC)
X-FDA: 85502368518.24.7342751
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id DE6E7140007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:56:37 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QMYZUCGs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796295398;
	b=JGIS+0YcQeOjI565BOYSHmD7YrOwoncpqiRwx5ll5oRVoWWRI8UCUEDc72YMQskCfXncOD
	JYXLweh6djSpqPj03cU9N1CnJsrMr5Iee2WZuS0IlHAUZPO9GJW1ur0cqDRqXa5f8xtwQ2
	PBLnw6+1qIrmmD/IXQKzU20ub13YPVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796295398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wym+Q+ad2xuNB3vTFDWXDTBiKyRMJn43BdkLQ1MwahY=;
	b=P9fQvEJ0Euoa9Tc1O848z0l5vL/bpd6MzH8JlIpmBmq0RfyLXG9V8DdeLYTCXUIq3n19+q
	tkF90AlwtOceA5MveGORddxwBXgy6PZcoU9Cez0WKWk/n+5XR6nrLm4979KReAWTwRXRhm
	XpTjS306eI+h7RW74AtyPPGe54/yYAo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QMYZUCGs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10BB061381;
	Thu,  3 Dec 2026 10:56:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 794F01F00899;
	Thu,  3 Dec 2026 10:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295396;
	bh=Wym+Q+ad2xuNB3vTFDWXDTBiKyRMJn43BdkLQ1MwahY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QMYZUCGsJiinLgrsGcUiWRFREBC5Tnumx0bEnb35tspjaSzeQnWvHLfVklJuaD+HO
	 /mO9dVv/2fQ677oQ/u563hPGwZlTrXjfNsSGZbrn3Cw62Av1OAGaqieV1qOE0tc82v
	 fpIISXjGkQiU+ndPZNCT90+tTypgrqTa0LZbM08KSJE6Hhfo8oGpXrGaf73o2LqgPJ
	 nJdNMabUIkJq1xHTQYqJX6sF/K34Xd17Y5HzUSvWAhTr17mCM6dSS8fNqtFUr5E+OE
	 iGk1BhlSEsaXr2ktF/iiURKqycgHo+OGSQHCd7KaY74x0JVUk5mxR6pfTbvkvhlHkB
	 6w+pI3MT2u4fQ==
From: David Hildenbrand <david@kernel.org>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Yifan Feng <evanfengff@gmail.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202001843.71256-1-evanfengff@gmail.com>
References: <20261202001843.71256-1-evanfengff@gmail.com>
Subject: Re: [PATCH v2] tmpfs: escape the space in the mpol mount option
Message-Id: <179629539418.5195.107896185020069228.b4-ty@b4>
Date: Thu, 03 Dec 2026 11:56:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: azi34456yx87qsu3fop6eiua1r9b6qj4
X-Rspamd-Queue-Id: DE6E7140007
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796295397-831383
X-HE-Meta: U2FsdGVkX18uFgSMS8uDK1IIV4oIkA4XpU3tUoUN900+cMFdUyWY5RnFJsRb2ISPCyKcxccqxiwSbFkMQ17UVh2RXU/70BIxppeNOhqsFtVTXcbVKMsRx8HRZ8gKDNkS0ujy/OT2Xrf+fegLPQ6T+rKMF8HmxW0hxprUi/T8TuGuXzxmTGV6OenFTqf4LON/tSZAuiMiyRLdu6CdJchhmCeBMvm0mA8laxjcQgAG5SaTNG5HSdU9KCD9pUyv8u04wyDkEKJDpj10zyAFfFVvg61pkIxIapuYD8e0fnfqy2L4STcYdkALb37YhjLCte9PVrPNw9ppTABPm/1hGZSgqC2X4YLuBeyTD7J2IzYU3MsqB0q0ndn1eY0Ttd/05ZTMRiYlxDtWHeg+XvjWrhm6G6GDFPoAx7dQpZCqyeE5camkr1jRCK7AvJrIBmLpThP/BrIH+cHb0hO8mgjoWf4y+sne9GXVVFK3aPK+iHcjCUYG3nyX0P6hLiUHhYcgu29s4FWl+ZzcMKYRTryuLBpZa5GYArV8dpyzzkOimMtNPm8ZvAzwsFCvZmBVXsEzmChH4z8PLIPPVoVYUX+0AmpeImqgkCsNnsdYgTIgh65AbBO3qpiimsXci8t17ZqlRzZhE5mBq5u6iC/dv+AJhcrw02KjrAyecKvkQLkoiO60YG9IitvgMxU8jvcOO3UNm8kLeY08fqBmDaTz1PUJWFy0DGo4uXKUvW7Wn79RKaV5ZqIr6SBwKS4wn1ltGbFP1YttZcBLmCAuBjhjymRnOfJd1hXlAtEMQUrjsmIIB6fEDe2yYEZI05+nFkpMSVFqzXhOhatA1vdcIUdWjot1hC7LwWdX40wb9FZYwhsBZVLGbv11JYM2xlCmwtgvLvMXe9tF7QX6m82fFUFD+yG6bnrd0Qk6wO9J5i+71b7YRX/jokfEjc4Yl/ZB28DzZTgYkxDl6IN9fYQ7OeCFZNmIg69
 IBT9scxk
 XkTveJYkB/GrON8pSAFZLJpafCcz/V+zCWYjc1tbK22NVEV7jD7D4n+El3huHHXfo2RXSRc95xewI8BCgnERHNds+TMqD/0dPHLSR+PAgTG+hWkUkpPpbDpRzmjFlGNun8acVzJSVGcOIWBv8/0KLUHglFd276JI3Kdc3A89/1OAOPY20pi2tu8ezjYjZVeL+NDFgOWCzNcD5GxKSV0fhSm5Ud8XRHro5F0acFsci1UWTk3lHMPCtfLPZvcm6arly4skTrF4b7zi+KIc7ziGvzI8LAmBnObdBQBWfBveVG1NuUTi3u2UdwPcydVjaXXA/BtylEQqp0Wt4m8vT1tkB6y937utS7XJhxvz6SECQGY7XXIdczY+I98asEhhP6t4Kkfe1gTrr60CKVnIZmeQNBShZzmRMFUavRMFzZYOPyFEWWFPxx5HD5CSjRKIELabDMByYi2xOeT5vzkZBvNwRZvYwRw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 16:18:43 -0800, Yifan Feng wrote:
> The policy names "weighted interleave" and "prefer (many)" contain a
> space, and shmem_show_mpol() prints the name as it is.  Readers of
> /proc/mounts take the space as the end of the options field, so
> mount(8) reads back mpol=prefer and an unrelated remount replaces the
> policy:
> 
>   # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
>   # grep /mnt /proc/mounts
>   none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0
>   # mount -o remount,size=128M /mnt
>   # grep /mnt /proc/mounts
>   none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=local 0 0
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] tmpfs: escape the space in the mpol mount option
      https://git.kernel.org/mm/core/c/a17c1034

-- 
Cheers,

David


