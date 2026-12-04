Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9D2A606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYW6Rywu
Received: by kanga.kvack.org (Postfix)
	id CE4A36B05B1; Fri,  4 Dec 2026 06:33:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBC0E6B05B2; Fri,  4 Dec 2026 06:33:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF9D56B05B4; Fri,  4 Dec 2026 06:33:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 65A486B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:33:37 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EE3DC40381
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:33:36 +0000 (UTC)
X-FDA: 85506090432.11.0CB8EF4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5BE5F1C0004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:33:35 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YYW6Rywu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384015;
	b=JKyG1U/VanUJlFhDSmM6v0K+7i/yTItDvKnqKS6yYStCKZzqDjtjLwAMb6qbIPHK+4Cb27
	JZukTDFpdMGbKm0rPTgyNrTbwaX4wMzi9N4f3BYQyv6+SWNEOBuSkFITV3cdDVL24+rjbN
	SBCuuHVbExGInR9rZ/qcSkvWgXLU+7I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384015;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q64JBCpi30bAJjAPvpfWjl8npG3Acc6Dy3T/AwFahx8=;
	b=8ZuejcMyOHtfATn9uwb/fwVk7gRyrwkj0CawY4fHQsxMnac7KN7oES07cb/r+7iwos+zQ/
	F9e7uXugmQzzlkg664Q2Rtuh2C2EWyWTkxXYexGknCSV5ui0mH4prPA/G3mnG6Ng6+rfaf
	DzM5pYnfNVMC0RoTjrTq+aI36iAjF0c=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YYW6Rywu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF51262FEA;
	Fri,  4 Dec 2026 11:33:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19BAB1F000CE;
	Fri,  4 Dec 2026 11:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796384014;
	bh=Q64JBCpi30bAJjAPvpfWjl8npG3Acc6Dy3T/AwFahx8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YYW6Rywu9fdMhws6sMZO0J//bgnWjahIT3+pNB4Lu6EV96yRHs8/OJbOdC4bX/CR1
	 uL2pmf/WHFfhVt20ypqDrskn4K2x3ELL4rq9yWcIU6fwBFHuCFBZLGtgzqfRExldoW
	 IS13atpUw5zVAY3Y/GwahuENmTAXE/VZpWSrsgvKI/2pNFFYpT7L+wzXiy9yaIjGY/
	 gLTRlPlREB25zgT39KLUgw7aBUGLOQiRGm9oQz8ryUspWaRjRbQ2krzLr1jyJgEuW9
	 ny+G2Tm7XNm0tpbBpFZU8RJvjJ0x3wsafPCvu6IzVpr/vXiYFU6bh9ZXKKfRs+s5to
	 Zhn8yIoGzXJmQ==
Date: Fri, 4 Dec 2026 11:33:32 +0000
From: Harry Yoo <harry@kernel.org>
To: Boris Burkov <boris@bur.io>
Cc: linux-btrfs@vger.kernel.org, kernel-team@fb.com, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH] btrfs: add __GFP_NOFAIL to the kvmalloc in split_item
Message-ID: <axKhvYe05tcd0TEC@thinkstation>
References: <d70e510bb641c14e48c55a48cf4df518818bd03a.1796340717.git.boris@bur.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d70e510bb641c14e48c55a48cf4df518818bd03a.1796340717.git.boris@bur.io>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5BE5F1C0004
X-Stat-Signature: aiic3nychrhhcpk4gb57nr51xboi8zkq
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796384015-821793
X-HE-Meta: U2FsdGVkX19ov5UTViLXegfvCMkUNqMjFzJgFcF/wwA+yr9r9iGKbClOmyCnZihdUHuCOmPXc7+IAmd1NlU8MDTGokrJMuWFITTLFAvho3Rp3E6SNgIxXIT2gHmTBCfp8fSiLPBG5t91bch//T5isBhTiqasZTNaizOf7ARuJELOt2nWo3zolNR8ozYOCJ/+BgTZsn0xIfSVtgYo9z8ExIO+FqsIXiS3ZFANtRfY5xsi9jjjEg6GU/awSWqTd9OyJA44o1RfHqWsEs6w6azkSMozLK3Hd9+5UZinTZc2YbEhS0lzf5d+c1PaTMLsvajmx51BTMDXpqTMO7ytq8cUvZk485GPN55PHkg7ZNSsZVO45goBDMpfVlMTsBOAFASqgiZmtXYNslT0DNJVDMKo/cn2ZP8oyiMMujnnqNpMKgPFQZYZqRu73KS3tPA/Gu4jDuovTPjFjzw2KB3OJAp/avpzboOdCS5YFdE9ldI9X2AoJ05D61GqWVOEXzJGvJ1Xn0NzZXLIh2etXod/2YYKV1eQZTNLNIoCRserm0xd4FLW9oNrajCyOSNJ38PUyn3pbN2VdEwzNqFdptY65JIbIglcnNwwVEVlqwTFyfaKnA2zfDQmhgKgzJXICpcomcuYeyHMcpxAfJDtsmApG4vTs1QRULr/Tzfltvu9Hg/E1ReeAQduqQVh0JnWeYJhiaz6uELhLqtft1ey/1Uv1bwzRk4Stg+f0+ssgDnNuFNSOKobokz+lVwZpiJBEi4U/naCcFWUZPFbju1RVjUWs1REfUNTPSBHticuSRDzlQ3pDTzw7ykSlCJ/DV+6v9wEIXCVYQ4NrfV2FQU7S/fCYG2HMc8uggABWfH/YiozEcstxAM+1vipNnrHdLILfFPIDwlzCUom80rij98Ykq17QNNrHdRLFFqimGEFf2YMLzDKty1kfFu7B/kI0jngO2jHVtUJSXlOUJNq5TcKsJgo+QR
 hA8MMrwC
 rHi/etHFTHmuedGoGjS2qXScgfpvwkfmLxhi6ukuMhUY+ndI3NhZ4kqG+bYosukzE9x+Bkpt/imuShV96jotKYnVjvIOAL06PyjuNsujT6tDfbZHT3cios+beU9i3f0NzEVPh/1AfIOQMxa7aWd1US5AgFPjEo96I40zU33gRqf7TPHc+7iwhbZ69O8DtvoWtCZFx7o0nmUd3V7MRxss4iA5pDCLtHz/OAq3HBmf9DK34vi8X6B8E5MPGexx2GYGADw0yvVLRJ4+bs1Jj1VHfR0nzcMHw1HpVIPW2vBu5OcWX48vVrcRfRL9tcnkXYahlCQJTpxqYCVVAC4p5QMZlDv+xz++RwdDVixqFq//UZsearhxW4WNWt/WLVIUPC0mYqoA7Xa9uWYt803ZpDZG+GYfOHqYrWbqSDsnnlVhMl6nmXgA0kjDvsWLuQ/5hbDs0szdUHZOgNBY7ODOBr6Yxq8ufw5m/o4E07pWJFhDtTOZYzrvDPgraTPCW5qapgJPZ0mWZhZJl+3syNuO1z1kammr80Td//XQ0aDcZk+GKhDBkTVg2rvy6KcaUf1CZmbAXOqZL3Yy40Y2391p0PJfOrEC5732DuRszbHVv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 03:36:53PM -0800, Boris Burkov wrote:
> The recent patch
> b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree split_item()")
> 
> improved the behavior of the split_item() allocation for allocations of
> order >= 4. However, we have observed that it seems to regress the
> allocations of order 2 that are more typical for btrfs with 4k page
> size, 16k nodesize and crc32c checksums (split_item gets called from
> btrfs_del_csums only currently)
> 
> I believe that this is caused by kvmalloc having a path for failing
> allocations (regardless of order) when fatal_signal_pending() is true on
> the task as checked by vm_area_alloc_pages():
> 
> if (!(gfp & __GFP_NOFAIL) && fatal_signal_pending(current))
>         break;

Right.

> reached by the following callchain:
> kvmalloc(item_size, GFP_NOFS)
>   __kvmalloc_node_noprof()
>     __do_kmalloc_node()
>     __vmalloc_node_range_noprof()
>       __vmalloc_area_node()
>         vm_area_alloc_pages()
> 
> This results in the same signature of an ENOMEM abort observed in the
> original patch:
> 
> BTRFS: error (device dm-3 state A) in btrfs_del_csums:1053: errno=-12 Out of memory
> Link: https://lore.kernel.org/linux-btrfs/2ab022c5c7e07345a9fc91915836cbd4ab2d25ef.1788819456.git.wqu@suse.com/

In this case I think it's fair to specify __GFP_NOFAIL as failing to
allocate it leads to a disruption and there's no reasonable fallback.

https://lore.kernel.org/linux-mm/20211122153233.9924-3-mhocko@kernel.org

> I believe we could attempt to also fix this by having a mempool for this
> csum deletion temporary item buffer, but save that for a follow-up since
> this is a narrow fix for an immediate problem.
> 
> Fixes: b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree split_item()")
> Signed-off-by: Boris Burkov <boris@bur.io>
> ---

For the kvmalloc() part, looks good to me, so:
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

