Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24A10606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPiTs/ob
Received: by kanga.kvack.org (Postfix)
	id 43C4D6B05B3; Wed,  2 Dec 2026 20:14:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4138C6B05B8; Wed,  2 Dec 2026 20:14:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3539B6B05B9; Wed,  2 Dec 2026 20:14:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1155E6B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:14:59 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 51F541A052A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:14:57 +0000 (UTC)
X-FDA: 85500902634.27.81F1C03
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id A21451C0003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:14:55 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="VPiTs/ob";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260495;
	b=VBjwS4QW9ee00aKHmXaNoJcEE1ZXyw23LsXeY6Aabg6a2S9HRCUdtjLf1YDmwQznuECj63
	sXXQyqvqrib92/9FKDbiDWaAp22/Mxe78nVbTlYzziLgTs1pzcM+P7UlGohGPW0Yfs2RcJ
	y05uL58UwCCzlckd7pUbc72e2rDnbYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260495;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=OKiPaCbxVZxzsGu7iWyrCZLXpzKhe25qzndiB7wU2Q0=;
	b=GpvDGIVo2Y/R6CRaNeP8VSVDZuSHwfvwQm3x++BSAMdkCn3tdvN9b+Ve2RxIq/DZXMP2G/
	lKwP6gl5MH/0fZHBMzB8k58eEUWul8hQlrFiDhzMCFOLE9v4DjXl6HyMye6aXr9Iec5QR0
	sKMDuKhnCeaGr8A7v1/hYRvqzyltxB0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="VPiTs/ob";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFEAD45030
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:14:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D383B1F0089B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796260494;
	bh=OKiPaCbxVZxzsGu7iWyrCZLXpzKhe25qzndiB7wU2Q0=;
	h=From:Date:Subject:To:Cc;
	b=VPiTs/obyBmAMT0BHfMtVx9QDJcVRFn0hi4vl25FxGvoir/haLWgHAbZMXXbbDlOO
	 HbaYn9oiftMkzZfVMDzqfcJFph3RMpwt6KiuHyP+GKrLorekY4CX4G6bBKbVYFzbU0
	 1oXfj24XEttuP4u90S/vT11K0sINqGBEeFhyQSvIhvFsllgZovdGkYBtwsR1/csJSb
	 mYjoSJARR8VToP4faVSeGBFdYUdMX4kQ/sULpV1iU9sNoZzjmOXMa3HeMu2Fy+nlHW
	 +qJfTVlpf7bt9hnCVwfYlhgLNKbpfdI52eIHR1zIHsrm1SmyFpbRW+DXglm61lAeKc
	 FIO1XMMz+NqVA==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d427836e9so1799262466b.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:14:54 -0800 (PST)
X-Gm-Message-State: APuU4Z/k4SHJSyhSi5XL5Dt7aYCvenikGkwaGp6aX3wG+3p04QHYu65v
	05RjGk48FV7MCPrBGj0oa0hnEdQWlJRPZhW7vkC+GfzLv3S2eNSJHlU9BYDJ3hAHnXPeoI12JcW
	D4IbQx9B50Gx/Vkbi70ASD+5HjlxLA+4lf1X5qD/uMg==
X-Received: by 2002:a17:906:c10e:b0:c41:5e31:5184 with SMTP id
 a640c23a62f3a-c513a99abe6mr3286916666b.13.1796260493795; Wed, 02 Dec 2026
 17:14:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Chris Li <chrisl@kernel.org>
Date: Wed, 2 Dec 2026 17:14:42 -0800
X-Gmail-Original-Message-ID: <CACePvbWec3ypy2B7DT+0fFkP-sAhbUQgcTFWwJ_PB0T3Z2EbNA@mail.gmail.com>
X-Gm-Features: Aa3M54qbr0IWBg7SYqs9mbkkltxiv57N4Qhroebhrsl0sIJc54TGzjN4l21caNk
Message-ID: <CACePvbWec3ypy2B7DT+0fFkP-sAhbUQgcTFWwJ_PB0T3Z2EbNA@mail.gmail.com>
Subject: Upstream Swap Meet tomorrow
To: linux-mm <linux-mm@kvack.org>
Cc: Nhat Pham <nphamcs@gmail.com>, Kairui Song <kasong@tencent.com>, 
	YoungJun Park <youngjun.park@lge.com>, Yosry Ahmed <yosry@kernel.org>, 
	Rik van Riel <riel@surriel.com>, David Hildenbrand <david@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: o44tfw7o91a3ii9fmmcafnqeygmzkiki
X-Rspamd-Queue-Id: A21451C0003
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796260495-510991
X-HE-Meta: U2FsdGVkX18V0eaQxeFj18i94BCYJLFYzGqgYOn/VkyR1nuBmrxwLonZpiE3cwnAImHeGuWwbyfzImtplgZDdCl9UlgSIk7sudk+EdhrcCvmmE7LPOHvCHH6Cqnrlfx4PY1Yh+ZjdkszZDLy2t7+Z90miX+cpI+31qODbSQWizDwFhCSFPB12unmpWHnRlPzvxtrHd9kecEJt7rxI471tMMfgl0u8ySHhy6kaK/ES+oCK5W5WeXWWRiHYKEarCOoFCBpgbzp2bzvBGmhvgz73EcFEcEXxvKfd8flxZPgYX8UVEVSeHOrlX7TS4+nyw0BFpGkrA4Vvvvh5eaSq/mlySxkinBkfUjfhljdC6/TkmhvSlaLYxPBWg0ZL/XxRVT02vFDYdcIWIkzPj0mXcZBj/+q4IZyvCrjmDTu8GjM+rGbd7uHNI0ENVCTaFALJtvTe41nw96U8HzeyMZgzbeeuWfxjaaj39MxtVNdL1vzh5r/DKEpL38r7yXFN2a9q47FsorYgddPC7UgI9h2LYyFSdnEH8itEyiKAI9HCSAoZeEnH+r1ZsZSQ8nRDhPkkxnumtDp+ubmnM7h+E8HtUHrOoYN9J88jz2giAW+lBXkX6b0ROl1oy6f7eCN5Eq66ohXRDY5DYP63USTfFVCEMpHGDhEVYZ0izsRJpnxc/70eDuDQMg0BngnWu3EnwVbnoG0Hq+03Q5joy6GrSd2X0OYVNcwU5/Q7RiqNTm4DvO+PIp/c3MSVXUPIEXn52/7GpTlca1xU4JEnEMVRr8riY+r1OapBOH12gKDVimPFFcp2fZyfpGhQ2nm3s0vgIxIm+oRo+AaTtVRL9cEobm0OXI7kGwmxLwzcvlphuROZHTGthR1YS/Twmhw8WFJJKV3EZd9uFHcgQhE+xy0X9QUVZIVhEPUsajYbstOVIXNwc07PWX3agR/DwVpySGh3uMZZDgPA5l4kT2wQEDSU3+k1EP
 Ksp9PRwe
 1kdq3EPeBPv40e22pvjmQWPLaVXNICDIbGNC/drD0uEi4CgnmbF2U/W7GdLa+E9Lh5a4hDsRM96g3HLhYMdpK1xXN67j9VxdRkSsx8md2HR3pozl3Q9FxRydTwNbin2XnmAanbMKc6Ctt1QxVkJpaEqDj+G4C6iDx3tltwYOQJ/fXqgNalkOvyH0TUq7KRfRsvFHXRX+SOk9Stnx8J7y+vFo9CI1Suko4uQpuB2f+O8tvptbntoyJtHCNuTiKdr8Rtr0ti9aKkfD3CyjWj+CG3jLOYYO/VvkupF6ZWHs5bdJC4d9ZI/hOBxnDoyfhKnNgPscBXeoZf0Ohd1mCEIyjQqj002Cswq9NmpkcU7OyrfzV6P/tm2IGjN3fMrWOEymGhxuaajANl3LRYtyxLxndar43DORaScoXnlaxFwPK8iVB50e3WwHoAlg6gDKn0XCkMYLkEfZyQUzPlz4cs0QiK0oQqsYsSMazWFwwaFVKbzvbg4pcDDM7Dl2VnY8BXTw3Y+EoUUM7kNwURgagYjvR3CYkbbwxfdKoYe8hEFSXQon9rV8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nhat,

Per your request, I will host some regular meetings to discuss
swap-related topics.
The meeting is Dec 3rd (Thursday) 4pm-5pm Pacific time zone.

I'm starting a new thread here. The original thread is here:

https://lore.kernel.org/linux-mm/CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com/T/#m622d16d0befe3b539d103ba60b65bb996c5838f2

If anyone else wants to join, please email me off the list so I can add you.

I'm very sorry again for the unexpected email spam caused by the
repeated invite event.

Chris

