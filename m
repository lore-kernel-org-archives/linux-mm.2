Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 833CE606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:15:01 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 8A0786B05B6; Sun, 20 Dec 2026 21:15:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 877706B05B7; Sun, 20 Dec 2026 21:15:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B4AE6B05B8; Sun, 20 Dec 2026 21:15:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5AE646B05B6
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:15:00 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CEB5CA12B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:14:58 +0000 (UTC)
X-FDA: 85566372276.25.5D2807F
Received: from lgeamrelo12.lge.com (lgeamrelo12.lge.com [156.147.23.52])
	by imf08.hostedemail.com (Postfix) with ESMTP id CA96D16000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:14:55 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf08.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.52 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797819297;
	b=ZZP5smeZvBVO57kfzWqfZ5jc4WFaFuCrC7rDQyYqazGKCJHVJAAovkaMkvS8dMdFlJmPsN
	xzxI6lgv2D1NOu9GQYX2SegaILqxNx/lFvoSSmFQMXP884Fm5sWUaHXDG0Sw3i0KeGu8Nu
	mfET7l79Y0zUrJS5A4pm7JeUPLjTxQI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797819297;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hjVi0Zmj0W+G1hWpSjm9EXsh4XJpK2pjMi/SxY/ItxY=;
	b=2UL+QqFm6wmYLPiXeca7+7vtQ8erGaO7vrueZwI50dYvyzFQFLD1i9yRmXMRxip6luIz6M
	P/BoozqT8nrn5iU9cKifTSprsb/0EGHjBwqEoogpuDBFwYJm3UbQudMV54t/8V+G5cs2Gf
	2jYXmFCrrD71I4fa7mgtkywYS3zAo9Q=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf08.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.52 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
Received: from unknown (HELO lgemrelse6q.lge.com) (156.147.1.121)
	by 156.147.23.52 with ESMTP; 21 Dec 2026 11:14:52 +0900
X-Original-SENDERIP: 156.147.1.121
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.121 with ESMTP; 21 Dec 2026 11:14:52 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Mon, 21 Dec 2026 11:14:52 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>, Kunwu Chan <kunwu.chan@linux.dev>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether
 swap is full
Message-ID: <ayiLnOAV/tueUSia@yjaykim-PowerEdge-T330>
References: <20261220142710.2727-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
X-Stat-Signature: s5caujjnfogfj53pysbie7aa4tbmc7pi
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CA96D16000A
X-HE-Tag: 1797819295-958389
X-HE-Meta: U2FsdGVkX18Bt0tEdiR81HQbS5pkLv3rbL6M46YhcY4xRJ3HNJIYoZq8/Mgrxl8Vw7mFOmEfkJ8JEChqQMTujI/OWY6N6hQJuHB9dc191u6beiqipFEbu+yepDYzd9FgvgwiYCm7+TQvkuqTDjlsla5O4WeouC9sXr8eX+TGAlno0xYCaIDVDsv9uDFBpmlTWBtTpGPu4h22e9OWq4NLqcREl/CCxSs+C8etOkCxFlIHfg9wD3/irl33ozaQsDOMk2QgojHf+l3MS8chvjm7ofQjhAM1inY6k8NOf9S6Yo1qObmoG0KLruC2wUp8EbJBgdhLL/rQpU6Ww2sGFu01D0uFKZBJ6E+Jf/IXZIWTKfSFo5ZgJDFXjauEaUNmacVL6xzMKcz6chii+3dHaK3ZJSIZKSOMgIfotGGXE8aoTTaXGd76AcmCyAwgjlnONwLoTc9UMYGNLqohwjIavk2X6ZjezI+ergwBZUttqqkGMPCWo/BxYpYIkNoAJQdaq3g1nAhyeDuJFB6EojYATu3atwz2nZazJMt5RQ3ijvPoVFt2klZW38Eb28g9qfkZxmD2a9C7ufuJhFrZGFAnN3Z97v6zdcc3PkkO7lbyPMD92N7seGyNVk0adMzufvDYaeJ6TcBU4StZ6zOxhVZJCP0NjuZiTh+3Un6kiNLrctAOHPYCSAegtgTjBKT+HFi7LDFU3YESSwtELaZ8CCG4rXiip+fdbQIMOsAI7odPnd5FnjuxxjAE6MWR3aC3CxsJg+eLSE8IGUICdaljdI1JpSn3nO36QTvY9I1JXYPZlPk1hTA3NsZ80GSnEwoB/ZJbcdo6mV7i7pGA6CVlBze4zKu1w4r2HDMshcSxeDtMr/GFUl+6pPbnHOKmCgKnSYMAiMy1CpWrGj1Fujaw1drwAheHsz/9XcMtTDj2kLSCDpS6QxtK6SfZ2t79xnAtAgYVOJHB3lbNlgGykvhIyze+jCC
 gMITzgRf
 Tw8FlPJ8+R3po6+2Lw+ptCAwKd6I390AvbsR6Q3YfVnoDSuQGjuD82NXV++ylXIwINfsjJd5aTjex/CmFFJY3o5f/AXKjPAME4ZkhR9YrIUYKhoVUAgpF8DPcUZou9+OaPG0W6XutVd8DJ3pc42jL8e/dj0+y49XNGQLGs9PiXVHG7od6VgD8QokZT4oOQg8eKhEWUWzUaXskyXCa4BuvJw4NEHO1BhrtJzi8g72dGUzoA9WvF9d7IjJ8OV0f0EPzTHZF3kpB7zgkjtixsoaiLMXLF+5K5FHZ5krwQiWYnC9OruO5hXdNp+4JBX+xyVSksnLdcEOXYERNZQCK8nxb3DYUv0HqsbIzxIISyOTQ1kkGh2k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 10:26:52PM +0800, Lian Wang wrote:
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
> 
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
> 
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
> 
> Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
> Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4df@linux.dev/
> Cc: stable@vger.kernel.org
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
> This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
> separately because it also fixes the current plist allocator. The
> one-line change is the same. The commit message now describes the
> swapoff error path.

Yeah. The swapoff error path looks like the only way to reach this in the
current plist allocator, since frees hold ci->lock.

> The xswap v8 series also includes this fix [2].
> 
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.dev/
> 
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b628..3c79ff7f53ff 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
>  	 * that updater happen to be here, just skip adding.
>  	 */
>  	pages = si->pages;
> -	if (val == pages) {
> +	if ((val & SWAP_USAGE_COUNTER_MASK) == pages) {
>  		/* Just like the cmpxchg in del_from_avail_list */
>  		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
>  					    pages | SWAP_USAGE_OFFLIST_BIT))

LGTM :)

Reviewed-by: Youngjun Park <youngjun.park@lge.com>

