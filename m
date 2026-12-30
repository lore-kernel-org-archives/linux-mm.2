Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AB2C606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVwYK3T+
Received: by kanga.kvack.org (Postfix)
	id 097236B05C4; Wed, 30 Dec 2026 14:56:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06E636B05CD; Wed, 30 Dec 2026 14:56:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC6906B05CF; Wed, 30 Dec 2026 14:56:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8ABB56B05C4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:56:31 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0CEAA80115
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:56:31 +0000 (UTC)
X-FDA: 85601706582.20.A36616A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3BF9220007
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:56:29 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YVwYK3T+;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660589;
	b=5tWW2272YEYV/Ubz2LLJXcT9ocoJ/mJEJzrZkQex//EAXm/mgP5QUoefsq2IlHS3KZz7vI
	+T5VGGX8UcfyeVkUZS6DMxCn03FaQ9ebsjhNqHzLCKXpv+LeQElbPGlFKnXaKVCXYtPO2s
	geLCbrnsPpluaRez1o8etAoDpvP3rpw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660589;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QyKgvf0iVMXGkO4PbbzzpF/E6j6JfXPG1cuDewr3niA=;
	b=ioFsbCnckojLe7nyLF1PfWvvRe13w5MxRcdllOcBGo/EpGwaBWqjcSQlFzz/lLLm6EDw+3
	UhP1Fje4N1fIfH/xY12xVTbmmnhPSJADLyaH5txUJgIPKCNMPcELGOtWnJEvq58NCNsH8u
	fQ6Up2v6yLkg69gVNfBP9AzAEON96MI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YVwYK3T+;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72F3143B7A;
	Wed, 30 Dec 2026 19:56:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0EBC1F000DC;
	Wed, 30 Dec 2026 19:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660588;
	bh=QyKgvf0iVMXGkO4PbbzzpF/E6j6JfXPG1cuDewr3niA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YVwYK3T+6J1ROLk22tS1BjpQNj0Or/n4YBGe7M6Gq/qjUSb/SK26vT8yACddjFqgg
	 2zPjG97SheoDuFdKVjrZyn8qP8FSee8hwRG8ujk2fKFjx6gAEAEZyHQ9FKcckEkZDT
	 q4jl2yOpwPCuG0hEroQwgm/C/t4ZKpvrAQk/RT8hXliNz+kdCngXU2entxewBsWpz8
	 t5as5Na+mAlqPSt21TeavmwiN1WWFGxTKAi1m1F9cJzJ4xXs9j9iRhDex6PKP8PVFC
	 jtlZQvdr7BHMK1YCOZr4enAtGoGsgZF/bRf+NF+sPMgPxlfuPdMDUhMSgRwwiDuYPu
	 Esd7/zb3IioSA==
Message-ID: <1778fd8f-cab7-4554-b15f-00a2f6b41daf@kernel.org>
Date: Wed, 30 Dec 2026 20:56:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/khugepaged: fix bufferless folio left behind on
 collapse rollback
To: Jelasin <captainai@foxmail.com>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org, Pedro Falcato <pfalcato@suse.de>
References: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3BF9220007
X-Rspam-User:
X-Stat-Signature: cc9mr9h663xxcgzehd95eg3ot4ebnn5r
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660589-800052
X-HE-Meta: U2FsdGVkX18zY1lFpFASZCtqULt2utSoP4aU32FQioMBJssv1E/LgeAnOxfpo/cWASPAEJZnBHPCXh0PDbikUynj1EnXVeht9iXsbW4O4NvUomvGIOId+qSiAyJbNP0wosATEgIUlosVhrbAT8Drm1Hsl2h1VLyRogqsGYOKZMniMZRjepuIpMphFqKxxxbOgC7yI8hj+bUFWzrUCvmoBgFgFtYFKwFP2nT0XpWjihAM/X6a9KPNZH2B9ig3bZOiKLwRLmdJmj6D7TwvS2r1ur9FOfyoTJAeEQC2IDID0mUpvDIAjxumXwU2ae+MKcpzZGk5hM/WMI++H1jU68oGNq8eZM7eaWhh6GFGjm54WQ9aVbXaJwoQGgPm5e+IqDQJYbFuB2cG/59mDuvx8lpLey3ZzkSHijCtvwgPjIdV4DnbHpbaQN1UmDO46bCdCs7O/mmk3+IdRBDscW3973NlQ4jIYRLqjJVNsTyJ3KLJbosuP5GTsreBg6T/heBVbZ7IlU9QwnlQwykql7Mi/px7loH/4Nh880+yQNV1lwep234aXKjF5o8p+MpijBqPU4Lzs3Bd+1KRG5VQIH/XB6/zZ9llGmkkY8CuWaCK/r2eLEi+rRYSVYtgihS1TIf0nTOiZdfRqKPsBvgzSH8yvHaK9STS4cMOSGd8UjxuDQUhMzeZN/heP/Ol/rt9pdbgY4X3gBjr9Ju4fCpG5lPw5DxuUGe/0pSUqszEYBNCB2/czlfkF3e3I1qr6jlJ+LoLK5XRkPr/SlL+6cSmMXMUdiH9cEQHOaaiNZ4T1ZRA+HZZJajT3/h7BT0lNDTdSQXMR5TT5wA52fuvKIwLczvf/+KW+lJiEqExInCE36NeBzdJAY3hzBnhT0lpmmzIRiac3aISzbkY1lZv85UMn1aM31PFtQv3E5Ve2di1btuaQXv8MTi6bK4IAJEmeQGLW4f9MK6flcJNdPbWoLBRjOj2wUm
 0rSMg590
 KEHXf1La3jRNAJmrI7osA/Khmep7irXvCckLjGk/HAA38GW/kq5Wjcb6wcguP5E7vG3KdLU2LOdnpPIoCpx5x4hO+mZzQasbp2qz22NvJeYToR7CNYgDo1Aq+IZGXfTknMFDx4KF4rvviNwvvpHn2r0rjTRuhVJRBj6rc0HNYuLqFwERkns9CWL2cDv97H+n+mIKKvKfUcVRbq2d7/qNOmTr0Ginwi4xOWCXYtt11rtkxIDc8K4l2lLCUtyZ6NhrhEOHlhpDRzs3pouqhzKUwVpPK+/ungpdeT28zejkFxU/BmAaYtw1etO0TAfCWXVW13SrkCmhLN9TJxLQDKd5F3dCzITlx2WEGXkkHlI30XfuKKlz7qI5XChNUyV34gg2o1XVOaDcvGs1zokd938dFXu7wj5+KhvnyiSN7490wPtTo+GJ8Filo9laqsXMLIF6XcKOjyLRprswkw4O9F4lvZtlQB21YdOeWt++trbBJNJCiRDU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 11:53, Jelasin wrote:
> collapse_file() calls filemap_release_folio() on each folio before
> try_to_unmap() and before checking folio_ref_count().  For buffer-head
> filesystems such as ext4, filemap_release_folio() detaches the
> buffer_heads via try_to_free_buffers() and clears the folio dirty bit.
> 
> If a folio has an unexpected reference, for example a GUP pin acquired
> by process_vm_writev() racing with MADV_COLLAPSE, the refcount check
> fails with SCAN_PAGE_COUNT and collapse_file() rolls back.  The folio
> is put back into the page cache, but its buffer_heads are already gone.
> When the GUP pin is released, unpin_user_pages_dirty_lock() calls
> folio_mark_dirty(), which reaches ext4_dirty_folio() and triggers
> WARN_ON_ONCE(!folio_buffers(folio)).  With panic_on_warn disabled,
> ext4 writeback later drops the dirty folio with a "page ... does not
> have buffers attached" warning, losing the data written through the
> GUP pin.
> 
> Fix this by unmapping the folio and verifying that it has no unexpected
> references while its private data is still attached, then releasing the
> private data.  The expected reference count includes the private data
> reference.
> 
> Fixes: 1b6444331beb ("mm/khugepaged: enable clean pagecache folio collapse for writable files")

IIRC, Pedro is already looking into this and related issues.

-- 
Cheers,

David

