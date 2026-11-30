Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81A1E606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCXHNePG
Received: by kanga.kvack.org (Postfix)
	id 641266B05B6; Mon, 30 Nov 2026 05:45:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 617A86B05B7; Mon, 30 Nov 2026 05:45:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52E086B05B8; Mon, 30 Nov 2026 05:45:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E9D3B6B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:45:37 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 846C31A0926
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:45:37 +0000 (UTC)
X-FDA: 85491454314.25.7E03CE3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id AF57680010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:45:35 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gCXHNePG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035535;
	b=s2HrWP9XYZDvJeMJUaCUYuEZf/DmniyRg90SxjXTey+PL7UVF1bLe5Ayya+rGYS5H3w8ZL
	Z6+TkTgsS4WKGg294ZgQE4Tn11NhkfaeU0J2hHX15LCgQ7gyyT5Juv9zzAJKDSJK5Xcrbu
	uTBxI37HcTBpLtO11higUEn4dFMoB38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ID5fxXjU5+Be4jDhbyDCi9qjRFl7432cuQd/cmH8h4s=;
	b=WKE/xLo9z26iPCWH+52q/R2qSXM8ajFEdzKhuUVppj5X2MCOzLCqIpObVbT5/u4fRPo2vh
	O4r7ntlMkLZ8jYqMapNyupQW7crUDt67qkUu5s4fiBTN7GQXfhd2v3q1/XAsiOw0HUnejb
	2NwNMTGnUNaF/bIfsubeFqROFoyLwlg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gCXHNePG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D30B417E6;
	Mon, 30 Nov 2026 10:45:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226641F00A1A;
	Mon, 30 Nov 2026 10:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035534;
	bh=ID5fxXjU5+Be4jDhbyDCi9qjRFl7432cuQd/cmH8h4s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gCXHNePG2Q88APoF8BNFm5myKo1rv39N6ooSNEq7rLrNHr3ZC5D3RSmLy5BLcmXYJ
	 2WIRd7P1TH7PA12ESUGpyvL/TW9Q5JQ/5HsZNZDhqRZd7M8v1Qqmh7KIcIF9YiK6fI
	 Jml0dBC1A40WTZZZARKuXePUnBOTWkJGma6NiQTTKdp7XRg2n2zUMRqDOx+uVaFS5A
	 7SnHSj09+aKTcU6Up319fBbnlf56Bs/d+ct/ewXm0o30RTo+pTjoJIEEPlbq/1UsQl
	 f3XaiLcFPkcsXl0bM021PhZJvyzH9vcBZUAhm1cstO45ma7zd4ON+87rI9y+XuGJfT
	 y3dbfUrZolK3A==
Message-ID: <54b1ffe9-6fcb-42fc-9078-3b79268d0537@kernel.org>
Date: Mon, 30 Nov 2026 11:45:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/userfaultfd: account memory allocated for unmap
 events
To: Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org
References: <20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org>
 <20261129-fixes-uffd-fork-acct-v1-1-f39cc449d92c@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129-fixes-uffd-fork-acct-v1-1-f39cc449d92c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: AF57680010
X-Stat-Signature: f8xqcnqpjia1xaeur6trh7fsifn67ef4
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796035535-463220
X-HE-Meta: U2FsdGVkX19X3i+8ZaGXTLz2g/+JQJ1h85I+saq8hSm7jpEn2y+Zn6bPFHp3l8FtqzL0XlruWkT+gtWiEbsTkST+OPDbvlcn+mlJliiNt9rGO2m7PVWhxdCuWRV3k7B+EQ0TVG8L3jWCRpqSzlGHV/pn0Pa3OZMQzQqjjIkBqGzTecvY61gwLzwbjpQOHFgRfzY4a0ZdMzQC1g3R+FVbqZM1vE2uRRWAeG4mMscBsDHRI7gPjBLIR1pWcsTOnVWgHCLFjUyhJDOtxz7bwQEUPshQLVaIQanvcCbfnN7wfCidY7ECvUyrIMO+aWVb6cgeSJ6m9HNG9GNWUKAO3pxxzHSJbknz17kgibans0mkyQwlpCHIg+wmEvKRlnTRTDnxThujKs/fj7k3p4v8kOQnBMyPZn2faeQiXD2UjBnsusFSAReYf6EP/QdFby8Vmy83JBbTR2eZgDOAaRlRzeKmhty3X8Q5kBJIWcs+JqT2fC3ocWufarSHJEtZebqaQs6zqauQ8TyHVF0Hgh/10snLywudvWjie0GMnxpwHacAKZnOvVSl3MTyJJThLo9a9YzMVGt2yi5qKaLNYdxH6VsawrKHSG8sYQd4aWN/nli0veqvcwbZtvXbUaDlIwyYHJ8j42lOP6EXzpfxCPrBx7I6R9TUtTR5X66KuiEBzCBdFgqwcf9jBLibpLEKLT/gvPZacGoWb2r/ff/O3uxdWDTPmO+lq2BEF9dMQDJUiYvSpNXrBAY8tSKjyDZztlcDaNSAaJOJTgZvTUc3JwntxVkAFAZ7ShGTimLmGMBW1FmO+F7jpTgbypXMfW9qWYOaod7i21qsw9kHg8P/l7Xfa+XRztPKLbBzh45Ueu6L+EI1lGOP0xONtgnLPdhuFDL/kL4bYutspuxCvM6w96WVtPQ0uEFrK/GNVo4U+nP12BS2tHGp+Gt/VTaffhhPTrDlyyPRpICBfxxcIthqf+fHa0r
 Qjpt0zyU
 Y9iXmirnBZnMSx2YHeLmppLrq/d2qVsDk7QAOTjsxImQwVHMf23fq7ragl+u6bTdlTaJr2TTZtxRYlotF/SzP1QMjzu03yqGJ+qBthVI2HGAg9Xjx7280KiG0aDVHc3z5FrHW5u4xfZ/3OPcxuctPvsvTSPY6yH0VJfo8Mpw1JntLh6NeKu5rd1S8Dv3MSrs0wTzYgBaNTb8gyvGegfxC1SLyQxxVk596Uyfuix/B54AXlrMgsQi75qbxFT7pTLxVxL9SBQSHI+pzHcghM/UrHSuau0YFI31pcFeRGmseu4sMF3Ddyo8XP8qnCUkX2WIGFbeTu8pHwmQ0k6doJ6pxGk8+4VyswyU3055TF9iy1HCqshHhqzk99rgaXddpDM8ws13DBXLMUBP25vUFUg98MZme7LKqHSFtYYyzQzlHm4yEzHBIL3qoT8gM5DuVDQCdltilbyUt+IARt+yUdBWGuoAGYIP46p0OmQSPF2pl8ZugwgjNWpw50Dn6HHL65bQCjLxpNZNQ/OjNSATSGbIwG7XtLzlfqDUjjMU8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 17:25, Mike Rapoport wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When memory registered with UFFD_FEATURE_EVENT_UNMAP is unmapped,
> userfaultfd_unmap_prep() allocates a small structure for each userfaultfd
> context that should be notified. These structures are usually freed only
> after the monitor reads the events, so userspace controls how many of them
> are allocated and how long they stay around.
> 
> They are allocated with GFP_KERNEL, so this memory is not charged to any
> memory cgroup and memory cgroup limits don't apply to it.
> 
> Use GFP_KERNEL_ACCOUNT to charge this memory to the memory cgroup of the
> task that does the unmap.
> 
> When the memory cgroup reaches its limit, the allocation can now trigger
> reclaim or the OOM killer there. If the charge fails, it is handled in the
> same way as any other failure of this allocation.
> 
> Fixes: 897ab3e0c49e ("userfaultfd: non-cooperative: add event for memory unmaps")
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [rppt: rewrote the changelog]
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

