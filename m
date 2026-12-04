Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC2B8606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niNAT83N
Received: by kanga.kvack.org (Postfix)
	id E3AC86B05B4; Fri,  4 Dec 2026 10:14:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E127D6B05B5; Fri,  4 Dec 2026 10:14:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4E926B05B7; Fri,  4 Dec 2026 10:14:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B6DF96B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:14:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 575F9C047D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:14:13 +0000 (UTC)
X-FDA: 85506646386.15.DF4F031
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id C01E4C000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:14:11 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=niNAT83N;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796397251;
	b=jM5/PPlqMCvHCQY+hqrJfMiW8UTP9E4zJvIbZTZ45MjqKTtRVYtE1X25EQcXMff+y/YcuD
	pNCSNHHMc6i/gLZWsG8JWnoKz6MyfOLsYg9hHig8CoNp4Krynk8hWtDVlKV6aeG79mX8TJ
	84C9sXJM5t7Bfl5xJX1VdmjoZdl/ASM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796397251;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3KDhmioDEJSPshdwEI4KmLdmrpPIIqN6fFa3wTCGp7g=;
	b=pgGYAU4WTvKm6jlLqUKjOYEs6uz+TfqrGXpjAPR/tXZlU5Y7WdOkoY5lx54myWs/j321u/
	NyORRdzklb84EIB/Vluxm3jK4Z58A5msUCMWJgMmhRno/JtVKaOnXwssws4zRf04JZUvPH
	hAlLtydlwYO3hgIROGQTaO5NifTjD4M=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=niNAT83N;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 325AC625EC;
	Fri,  4 Dec 2026 15:14:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A449B1F0092C;
	Fri,  4 Dec 2026 15:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397250;
	bh=3KDhmioDEJSPshdwEI4KmLdmrpPIIqN6fFa3wTCGp7g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=niNAT83NdjbACaHu/jFGQMBFosXRtz7AY9Lu0Z4ezpekqTjMHsS4GTgDDn4QbOg3I
	 b8FYgltf27HIYlHE8z9fA1hhq+ihGKk7Ag6GdOv20DSqsCJdInspEa3TxeDBiNhdaZ
	 vI16LqvwKdZtWV64Bm2Ejt6pYEF8N/r3G/0LaPw/AxhpG+kUtkr9u6ymiU9oHbfEdX
	 lBhYBpHdzPrfgr2EXW2Lmxh4fHji3Hh1OKlcHxZcNmo0QwvrinrIZkEpuNyeIKLNfJ
	 UgXqNxNi7aTCjkvAVKYmSZ69e3sbf4taFt0GlrHQCv71HqA9eGyJF38af5V9y1KAP5
	 dWTDO0g/InqsA==
Date: Fri, 4 Dec 2026 15:14:02 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, hughd@google.com, 
	david@kernel.org, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, 
	yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, chrisl@kernel.org, 
	kasong@tencent.com, baohua@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, 
	riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com, 
	atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-ID: <axLYJ4jGuzVBHqZK@gremlin>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
X-Stat-Signature: ns6sxnzkb6y71hihgp8gyb6hb1qieo8d
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C01E4C000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796397251-569755
X-HE-Meta: U2FsdGVkX1/X22ZxNGIN1UQrsPhlgjO1nhkjNRJDHlD+s+NjcSSe4VacvKpK2IpwQrGbxPtmUuvBThwlgIsdBtjMNNw6w5ATZInOv5qtk66+k8P/TxQyOQgO57T2KWdfVpsxeOjB3dlqsiEjHQ+t7iI2DOtS2QxOL1XfeX6fbRJIuWeFXYo1vhsj4Mggsz2XY0LIRN0wv3MKt8PCGiKnkmBOXSqnn4SqDQ++IH710943OsNpHleWwzK7NZGTmdWjeBxBMIU3W4sAw6bwpX5jAcmX7Lpo0G+QUOGEhv1oL0uyJjlpD9d8UmY32kjiGtTsMgDs3Tov31zybLVMn2XBVPuxWyNf0CElHyjNfrIiY83FNvgCmIHTRbDrkiw2nVdOt3yVZnLRZX0JIGufYGBBeLSW+sbYvXQyHSIVhTu5K8julE5p/YQOf7HauMEcgHnc+v7mrkH5xLuVhftXfLqskgeTzFPOhlpDV15IAN7BtOUtUYszz2r0gy6uwQqcbBppcNsZo9NBzUiA9Ct1TUK0sZDUp8+Vfz2m6O1a9c0Qg9l37M4atSjzvklpdgixkldLuzT2yHjiASROyoFTdXdoJXFWAJ/mWIRuWhWXNKZ18CTUvSG0VdCwMRu/mC7EP61myvA/MOOxCZsS6w0h3iTa+ob9VpEEy4S6QOpWvipuk3zY3vXhGLCjSqNJoZviYJbyP0Eppy85EWV0BiDIr4433oMNnnpT23XSUvg3vP7N55zXqHwB0JKEpX5tIg5Kfhkr7xEFFn+6+WvQZO0mN3Zk60VUoFnxAhxyT+bLuDetVzS+YbDWerSHn7Ni2+gVCpRWMVixrsV1/zbMW0dT660KLkf4mXNKedYNKukctOzu8IUjuUZ21HGeBT1+K6EE6A0XPSSVWfaPEvpG5WK1vDn10SC0JFgTVO6JWJPqQNKsR7ymq8oCdLyKH3ZZIYD9YJIsJBgiTaHRqpoT5ejHDMD
 Z10plTcb
 SmfD9t0b5RnrJEe4h/puGsTg5WNTR9KIROhh8SvI4gMqVEtoRXmg8N61os+QC9sByw74ox6fzMBKBmDs+DKhkzTg09E9Os1gm7LuCECKOtzmcwnkpWLEr6NG5im6egTC28ZjLN3T8vh0hdqmLZOFG1snMU/1K7mYScqvA/dTXWvHGxmsUEvtCLFx+73M43fG88MC/wsx/VsetErb2hO+yI15rXi/8fJF8sYE9ywYenTWOTBR4Q8QB+ks7lgM8DrE3gxJqz5dNFKBn72R3pYmqSe1kQdCCRtRynJTfrbEAz+gBmsUC/p6yj6Pzh3Mvn3KGJ+uEQlul39lHJVcQzlOJ61brxmio5KsN8mt+PTc3pXciHR/ePH8DcjC1nCdFQ15uPkFUE1TuzKWYjd188JP4zd/5V50kihsifeda0zm1Fm5vYxtjaYem5BZQoRkceGodjKaSoij6jjFydD1SOZD7vIY/QVeUmBvGoRKl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:02:53AM -0800, Usama Arif wrote:
> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
> do_swap_page() skip readahead for zswap entries, but
> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> devices.
>
> zswap decompresses in the faulting task, so readahead has no I/O to
> overlap and only slows the fault down. And since zswap loads are
> exclusive, pages read ahead but never used stay uncompressed in memory
> until reclaim compresses them again.
>
> Use swap_entry_synchronous() in shmem_swapin_folio(), like
> do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
> which already uses order-0 folios once zswap has been enabled. Entries
> on the backing device keep cluster readahead.
>
> On productions hosts that run VM workloads backed by shmem guest memory
> with memfds and swaps only to zswap, about a third of shmem readahead pages
> were never used. In a QEMU guest with a 2 GB memfd in zswap and
> page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
> this change and none after. The memcg grew 24 MiB less and the faults took
> 12% less time.
>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Something's gone wrong here, maybe the original series that introduced
swap_entry_synchronous() was removed from the tree but this is making the
for-next tree not build:

mm/shmem.c:2583:7: error: call to undeclared function 'swap_entry_synchronous'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 2583 |                 if (swap_entry_synchronous(si, swap)) {
      |                     ^
1 error generated.
make[3]: *** [scripts/Makefile.build:290: mm/shmem.o] Error 1



> ---
>  mm/shmem.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/shmem.c b/mm/shmem.c
> index 344f7edf5e15a3..eba2a22af9a052 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2570,8 +2570,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>  	/* Look it up and read it in.. */
>  	folio = swap_cache_get_folio(swap);
>  	if (!folio) {
> -		if (data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
> -			/* Direct swapin skipping swap cache & readahead */
> +		if (swap_entry_synchronous(si, swap)) {
> +			/* Skip readahead: synchronous device or zswap */
>  			folio = shmem_swap_alloc_folio(inode, vmf, index,
>  						       swap, order, gfp);
>  		} else {
> --
> 2.53.1-Meta
>
>
>

--
Cheers, Lorenzo

