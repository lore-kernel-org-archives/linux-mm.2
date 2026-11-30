Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED081606A330
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFiz8Efy
Received: by kanga.kvack.org (Postfix)
	id AFF506B05BE; Mon, 30 Nov 2026 10:26:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD5F96B05BF; Mon, 30 Nov 2026 10:26:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A13616B05C0; Mon, 30 Nov 2026 10:26:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8251D6B05BE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:26:05 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F20AE1A0A1D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:26:04 +0000 (UTC)
X-FDA: 85492161048.30.B02CCC6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 54DA52000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:26:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mFiz8Efy;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052363;
	b=v0AhAuyWjOBPAh1GnWSuB04TCeSkWyFHnj9nU1/il2KVrHNqOOSYNDSMBAM8YPt4V+SWOh
	f0oEtQo2rGQ5Jf1J2J0O9jLHmCpT5kmzoZBsxA0lJXTccEY9HmRCzYMf81kNgJ4aP/qFQV
	FIt4WN4tFQdSsxV18PZNfvMH+FS/vQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rVF7PiKZ2j7PLuzbaxKez9WM5PqqgHnz2m76FNd1p5I=;
	b=y0+YsrSJ5SPQQ9Fl3J5I5Xg5hIaaCVO2w7iJygLJ8rQqPFJ0iPr1Z0Dcgtm3XsCcSAUUDK
	SBpDBCC5Siw2qq6kmC2Hs48ndF03IcMr+44dOXJP16LSpI+DlvEajOhbGu2yCWxHVTVsVo
	1YTjFu7xsiPVdAHXS0suTdyfOm0tIt0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mFiz8Efy;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C460F62197;
	Mon, 30 Nov 2026 15:26:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97461F00A22;
	Mon, 30 Nov 2026 15:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052362;
	bh=rVF7PiKZ2j7PLuzbaxKez9WM5PqqgHnz2m76FNd1p5I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mFiz8EfyGbp0uIPpYHf5yR9rQJPSqlW3HD06cM6aHQe7v59BPlHQWoM6fzU/Xq8w3
	 k92306rum2UDNKkTjtqA3hrYBPsWJU+QFRqvvUvSjT87/mMMg1u0/zKssE0wKtAwd2
	 6IDmUfU+EFKbPR+qoE/iSqEqyeLjw5b0zt9pA7HPERfGEi2KNsSGEQmrenk9ryjPFg
	 xiRAr66z1yY1G1h80QJfn0PpIoHn37zmct62IPbhMEf6alBeJ/ZTpo+kF82B9+a1AX
	 sqHmEemKIe/+fWpibUxgvnhsOUb1J5d7kW+xloMgtcQjrsz00IiOXXaBpUDplMeH1b
	 d0tiwGYQTwRHQ==
Date: Mon, 30 Nov 2026 15:26:00 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 4/4] mm/slab: clear stale layout values in
 calculate_sizes()
Message-ID: <aw2UiK1TKQ4YTP4g@thinkstation>
References: <20261127-slab-ai-fixes-v1-0-cf13b6be6692@kernel.org>
 <20261127-slab-ai-fixes-v1-4-cf13b6be6692@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-slab-ai-fixes-v1-4-cf13b6be6692@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 54DA52000D
X-Stat-Signature: jk8sp71eo5fagy47dm9nkkrgdsmrznms
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796052363-544552
X-HE-Meta: U2FsdGVkX1/jiQQP/eozcFyrIMedxe/enJAo5NsJkciQ+0NA2pJerysGQEiDdT16OoU3Lq18BkuSYFFf2e31p9c6iTS2JgBklHzafZl7dn3bxtjRkF49qpI3+zmtdOZt0tgqfSfFAjgl4JdYECoa0iQbCDCQjiJkiFZeWZjL1qhizsYmiDzIC1cW7XMgIZsouAkphRcGBIVO+4CcxzzJYc/xC0P5t0Sc/lEXmTFZXpQOz65vnwXB8QC3KhpRX107PEzIRyvSg01p5StEkh4U7eMIT7QLYQMW6Y48UEL9iOjodFblVxlXDM8iVArVNDtKFC3a8KSZEwhr9Ai1aVdYteSITPWMG/qaoUSaykJ8jAbq/Yh7UcO7YQB1q2n8nIfJvGcIHZBLsBc8fBkWbj1sTWAmQRlxj+56V/RNgX3+FnAShRqhTb9ndnGLDGiPuYV9BDi40ZHrOEao5rebqkADuxFKM45Zm+/71JJ94L3p0XJci7JGNxPZH/Of7cHisRU9cGBJhOMjUY9e5125BqXbrdEY/A1RhO0eHerGf8RSvPQmJZxY9tSvEhCQugpToqZssLoPRhy+Bvoi35CeX77sBE/+4Ne6aBhRdcxkSDsFkhrQ7sXtiI0ZPInCTW2HS9edkaz7N9UNloETGMMnlMSrw0x2Z3zX5WB9/sosCzWINl94JV/ZmieuaIpQxXZKHwAV1VF6Mv0OqkJTQDl07xtb5qhJDnCLzlJQu45bbBZ4Zy4I28tFG0BWrRtcSpF4bhVLwd65luFWg91uIbI6u0fyuEsFGbXU0rfn4SMmXoJhlijqRbLIYyciHY2XIwE3wDd7VAHJVrfgMFQGTVDOw2s11Pgu3ghsE41kmBFR8hshmJqfhiM9vFAYClEJqIETz3oT7of9nZOc+tYmtTBZ1MWfIo6J1LtuEGyVpkWhNluSd/k8oGKbXXEU+Ycs972wIm7jpn5ED/oEwpi5WFIANAj
 OdLTS0tL
 0rubJ6AvisfS2tVwjhPwC8JmzowrZsl5Z5dAn2ylu6RGKe7NJGBx3ZTUm/0gdxFSUEi9BsP/KzOXiJdIuYAOR2+nO6FZuNCx20k5eRaarfKlIjFLZKHjMKbFH1Bu2G9ejBbAFSn4llLWxl/ERhaRWl3nvt71dhKk6Hb5aD8TP5K4w6NNTxjJgwer8ude+ySpSOdKjav3yfDL5LLVT7ZSvgRSasTjChDUZLvvixbOit+IlQ7LZL5DMEeYceAHZvOorHrQSVRvvzaE8hI5yoI9yz3xA34dfqwrliu42L4G2bmVRVkTrLyHlkfPfagu7beBjEoqW2m88hSmzTmahb226jW7kzr1dzZuOtel+9uZrqvCeIoSyGFKSrhCgjwmsSiywOMR+Zfu/ZkryjQ/OBD4P3I2x3S26WJhX9df0+HcjcN54B3i8NhsTw9SMA9blWxXfAQb1lE8wg8iv+jsoH0WazrRADnRNChpwK33PhR6wGzpsSAPCHFzn1aTRy4Robuh7W99TAoTJBfpxYyUKee8G+18VgBX6sUHU/ygD/ieDJ4cCFddE0I7NqZQ48pr51QFG/Uif96UG1B/hO2A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 09:12:33PM +0100, Vlastimil Babka (SUSE) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> With O in slab_debug, SLUB can place the slabobj_ext of an object out
> of bounds: in another object, or past the end of the slab.
> 
> If debug metadata raises the minimum order of a cache,
> do_kmem_cache_create() drops the metadata flags and runs
> calculate_sizes() again, which has to recompute the whole layout. But
> calculate_sizes() only ever sets SLAB_OBJ_EXT_IN_OBJ and s->red_left_pad
> when they apply and never resets, so the values of the first run stay,
> and alloc_slab_obj_exts_early() uses both. For kmalloc-cg-4k with
> slab_debug=FZPUO, 4K pages and no KASAN:
> 
>                               first run    second run
>                               =========    ==========
>     s->size                   12288        4096
>     alignment padding         yes          none
>     SLAB_OBJ_EXT_IN_OBJ       set          still set
>     s->red_left_pad           4096         still 4096
> 
>     slabobj_ext of object i
>         = slab + s->red_left_pad + s->inuse + i * s->size
>         = object i + 2
> 
> The fix used here is to reset both values before the second run. The
> s->offset is already reset that way.
> 
> [vbabka: consolidate the resets in the caller]
> 
> Fixes: a77d6d338685 ("mm/slab: place slabobj_ext metadata in unused space within s->size")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Co-developed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

