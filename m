Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37757606A61D
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwG43qHw
Received: by kanga.kvack.org (Postfix)
	id 0EE3E6B05B2; Mon, 21 Dec 2026 13:20:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0779E6B05B3; Mon, 21 Dec 2026 13:20:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E840C6B05B4; Mon, 21 Dec 2026 13:20:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BE0246B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:20:51 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3D3BB1C4DDA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:20:51 +0000 (UTC)
X-FDA: 85568806302.15.5777E18
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4D66BC001F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:20:49 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MwG43qHw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797877249;
	b=E4wt7f/TMTGjy0Xn3fPI5v0C00YahWYZEFFmh1JpJnqDtdBBEAhX4cJrEsSHXI/J0nc/s+
	Gs3KTW5I98Z8YUAttAPodmVoi3vddG13zZS63Jgzz/NzLml7BS7NFw/BuAFAUh+cU90jef
	fkd8R/jq94hy8UciEmtqHlym4RgeRbY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797877249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AOht+yiKka4QckYJKgrp5zzt9iB54EpsEdNiArReSqc=;
	b=rTbTgvltRfPtBnnRRhlBh0QN6jKFnxQWdEwNq4UPfW6EAsNak+zOr7K1phR7Gfp+D+wQ62
	ByE+TmuR1a46HUK3YmTwCnAKI3CzbBbe1z8SJ7cRGCzLDRmhK1JUODXmxEeSI6FxwH20RW
	KPGfVR4ru297sCJdQY5TzxrAK/QCYiU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MwG43qHw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C7894076B;
	Mon, 21 Dec 2026 18:20:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07CB21F000E8;
	Mon, 21 Dec 2026 18:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877248;
	bh=AOht+yiKka4QckYJKgrp5zzt9iB54EpsEdNiArReSqc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MwG43qHwxWsoozq6AXSyt11JhUKAXD6fiWkiv8EIfmJMbZwOvLu7jFKj9KTpSGqjh
	 Qw61l/sBpHAdGVRvayGAnquyGKmXeQEldRXMNvIVeCLXBlyoc3q4RFrsDxV6Jx8Hv+
	 q6mfci1M3TAZ6fKLsAhiD93Z+gdfIvNyk3l4ZycgbeLx+hwXOOXByXDAW74UYAbKth
	 OrDuV+llMZGVFFKRElt6oFhtNg4yJ507FVfJpYTeafSCuFLerQVmP8DxPuYOFbMG9F
	 3P9yKnxKgzTg6MXRRIdwW6UWcPCMLY7oC5r+6K16LQrweKhDA55QG49ruUd03vNQ1u
	 y4MubEkmvYi1A==
Message-ID: <d48bd57f-12b8-4e96-a43a-dd93e0fe716f@kernel.org>
Date: Mon, 21 Dec 2026 19:20:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/madvise: skip the shmem swapin walk when nothing is
 swapped
To: peder.bergan@gmail.com, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, linux-mm@kvack.org
References: <20261221-submit-shmem-willneed-zero-v1-1-fcbdd62406dd@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261221-submit-shmem-willneed-zero-v1-1-fcbdd62406dd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: gtk7nih9hbwcwcyocftro5itphka9za8
X-Rspamd-Queue-Id: 4D66BC001F
X-HE-Tag: 1797877249-724000
X-HE-Meta: U2FsdGVkX19z6Qif4JpMFCj2zp+ocvY4N5E99AyY4VlX/R0yU52+TVsqdkkjzXgGMAfKNbgSj4O58LIK3JCSbt6WShCALMHfkpVOQ25CWhRMRtgRizlXck4jjUMNuXLY4JXj41/yTzBGvfIwFD9R0XeAK+OQVfYE9eHf/6v7g69K9k/fuG/MjrEbELHJQWAjBXKkgJZrsPX8vnVYnneYz2E+IJePXvLzYu5vftTcafIv7Ya11lUgNY+28JWKyKHf7GGWEBU9T3BJhFaOH5Vk+6okcj/NqA/ft1h4/na4oj33yAbriQ4+8+PSvr6h2quByjbQh8UK3xWn2t0p+hNlASvlv2I+2TxuYiYkUnHzl2LVVED0V0D0y7su9h80lKeEDm/ZhPVwnGMQMICmu6bWDtuzHLNaPODgrAYSOGoJVHZ8ufcHD0mj/TVfHy/kLzQvOuYuApZmvZibtSNo5A9THqCGgfLSz6c9B082pybL/C/WkWov48wYbEHpvUDndhnfOGJ4u3uGp3VSc+An1Mi+8CMOHDiEfONdJsL8z+EKNfKkggmxlPkAFUL/jxlWX+7xGPPwRI10RokiLk/SimL5NvkILDjj+yTrRoJ1z0vYdDK4MS+1sTl1qkeZgVTwTewniYrANCSMRYIJhJjFczJQM63mDZYjvT7LnAvZXgRY1uVOQIGBgiY7Gg5wK50Tbgc0dF3KyG8vS7cjUpQIEgdAUUqBLtLf0UxN2z48rhIdi9DKApVXoqB8+ia9gbtk8uGKPvSY0RP+DPJENOJxfFNEyLhacb9zmkvC8jeyKdO6Ea8yMNCzmeVHlNX3t7zZ2al68AXUl8kbyQrxXu7BaDnaACtt2euBv3/Cq7L/j2x3IXM4ONJyXdtmEqUnJ0EYPkQPCrN6HYEGVh0ZBVeQHIgacg1QH2DAC6/5P2heUxJEKINk3TNZW8WNxdJY5DSYdH6sTcjRSM+RyPVZaVgDv76
 LwFB5/CR
 6cI1lBQdiPG1yJVqG+M62wMhWs2F6Drl4o4ezHN4OXTQJgSWA3SlDOQ/tc0ZiotBhphvArvGai2h7YY/vX1z4h6VoTf1P1mbWq0lvK4w9lZxU2sns04rVRCPjY/68iVk/WLCOKsAuRDH9Gg5xj8xu4rFolX8bCLVABoGWMPfMQ14vvS9Rf+9CWjnNdnV8QCXkijSTfkhYWB+C3EBXIoAabiosH0BiBqbESGE5pMa8EN0h7SvzKpEz8DMDB0+OWm5G/Q3xkpFBI4GRUSYmIscGJZnxGyopwtgCCxZvT0ckQJnfI/8n3LxhwDA0TbQjEkzLnuqVvoy2sV3keB8L6nk+FHY+LmnbtcRGunNRDTYMKW6FsqcyOP6HkA2yFZHbNOQlfsoG9+slN2KXZQlXo7a4YjjN76+cLCsmFW7gloqCK918drKKGSdKt88Rv90KsI26qoYb2Pck5XsvKH3j6BhBcEF7JoSYrpt/sFRCmEirRGz0UMp7B+1YOzVvoIGjWLhmCZZZ9STj1BaX5rFKa1ja6G8mT/a8wp7lXE1XeddZj2+me7hexeoc/EAtpByEoap7pUNgSCJpcIS51SD43LgPcoX0dEmM9skYrK38
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 11:22, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> MADV_WILLNEED walks the shmem page cache looking for swap entries
> even when all populated folios are resident. Check the inode's
> swap count first, as shmem_swap_usage() does.
> 
> Shmem increments the count before publishing swap entries. The
> lockless check can miss a concurrent swapout, just as the walk can
> miss one after passing its index. This is best-effort prefetch.
> Keep the private CoW walk and the LRU drain in madvise_willneed().
> 
> I timed repeated MADV_WILLNEED calls on resident ranges of a shared
> 256 MiB memfd populated at 4 KiB intervals. The table shows median
> ns per call over 24 pairs of boots on a Ryzen 7 9800X3D with one
> pinned KVM vCPU. I alternated the boot order between pairs.
> 
>     Range     before     after
>    64 KiB        109        77
>     1 MiB        520        76
>    16 MiB       7107        80
>   256 MiB     112633       129
> 
> With pages swapped out elsewhere in the same object, advising a
> resident 16 MiB range still took about 7.1 us in both kernels.
> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
> For the resident ranges I took the median of seven batches per boot.
> 
> I also timed advice plus first touch of 16 MiB swapped to zram.
> The median slowdown was 2% across pairs with one cycle per boot
> and a zram stats read between the two timed intervals.
> 
> With 11 measured cycles per boot and no intervening stats read,
> total time rose 1.1% in separate builds and fell 0.5% when I toggled
> the check at boot in the same image. Both 95% bootstrap intervals
> for total time included zero change. First touch alone took 0.7%
> longer in the separate builds.
> 
> I also checked private CoW swapin, concurrent pageout, swapoff and
> readback with shmem huge pages.
> ---
>  mm/madvise.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/mm/madvise.c b/mm/madvise.c
> index ebb4ce7daf6cb1..adbd756993a168 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -249,6 +249,10 @@ static void shmem_swapin_range(struct vm_area_struct *vma,
>  	struct folio *folio;
>  	struct swap_io_ctx ctx = {};
>  
> +	/* No swap entries to prefetch in this shmem object. */
> +	if (!READ_ONCE(SHMEM_I(mapping->host)->swapped))
> +		return;
> +
>  	rcu_read_lock();
>  	xas_for_each(&xas, folio, end_index) {
>  		unsigned long addr;
> 
> ---
> base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
> change-id: 20261221-submit-shmem-willneed-zero-dfb2b2b767fe
> 
> Best regards,
> --  
> Peder Bergan <peder.bergan@gmail.com>

Ignored [1].

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

