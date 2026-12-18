Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0090606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMYzZHig
Received: by kanga.kvack.org (Postfix)
	id A713E6B06C4; Fri, 18 Dec 2026 15:09:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A22376B06D9; Fri, 18 Dec 2026 15:09:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 911876B06DA; Fri, 18 Dec 2026 15:09:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 260A86B06C4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:09:46 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A517E1A0998
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:09:45 +0000 (UTC)
X-FDA: 85558194330.10.2AA09C4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1F3002000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:09:43 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dMYzZHig;
	spf=pass (imf31.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624584;
	b=0TjXgrpwwCmHHvsgKuxaMcBsCn3XhmCHG9oEI6nutm1icCKPb240jwwC4NwWZGzRllRfhw
	yNpNUaGSjmVplBRu4hvwdnvjSjC785RcupDyOXPk9vxY1pGbfocNXA5Un5vg9vCcG2YCb3
	vOZQT2vpDd0bEqp6nXcGmKpdDEObIhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624584;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+NpIrtjyVKrsH3u6p+B+L1uUALSsXW0dU6xvtzALwbY=;
	b=F9gCEaK1NTnBFDbuTu+hAsS+w10nrCDfdpuTTFbShdQr9DiboaNK9VGy8B7Abb4DlfZ0ti
	xmcfuB5CbYsYY3UYXkJLNlo6uWiSNHH/vfqHhdrmpGJcSOl54xgIsA7VGokiqTDRtgxclY
	etqzSL9uruo35vuedmycPY/BMBAfysI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dMYzZHig;
	spf=pass (imf31.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9DDF761817;
	Fri, 18 Dec 2026 20:09:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558501F000D9;
	Fri, 18 Dec 2026 20:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624583;
	bh=+NpIrtjyVKrsH3u6p+B+L1uUALSsXW0dU6xvtzALwbY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dMYzZHigkczxwTSK7T2LokZ8C7+vg8ZBbJYckLtDC59rh/GEf03AHPjpxGVVjpXof
	 fMm+0C1j75fgWnXy/uZT3JeT335BMywHDSYmQ0qpfK0Kxs8rhDJoeUq9W2iQ0E5KE7
	 MEOXl64o0bQCme76jFJdYjhUm6/4qkI0zfGLFgT3sKrHqR137iIPeT3Q6ZTMXKw+wI
	 COAfZSAPSRsvfQBo0UwWIdHERqQ5Lsfe9A1PxKHk0doApp+KMYF/PxxvRtfIzZ2zON
	 Kl496c+NaAhDvl3i+hmkBoxKcFo97l8lmLL95fi1NruItbz049gMnW32mb/P97ZGH8
	 MkAkgdmkSnEDA==
Date: Fri, 18 Dec 2026 12:09:43 -0800
From: Kees Cook <kees@kernel.org>
To: Dev Jain <dev.jain@arm.com>
Cc: Matthew Wilcox <willy@infradead.org>, akpm@linux-foundation.org,
	gustavoars@kernel.org, linux-hardening@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	ryan.roberts@arm.com, anshuman.khandual@arm.com, david@kernel.org,
	urezki@gmail.com
Subject: Re: [PATCH] mm/usercopy: harden bounds checking for vmalloc
 allocations
Message-ID: <1797502807.8f2bbd6d71668560@kernel.org>
References: <20260722142936.3287702-1-dev.jain@arm.com>
 <f3db438e-6cf7-4ccf-bd4f-379c549d1e9d@arm.com>
 <amXldUo3LfIGs-zs@casper.infradead.org>
 <0a312983-3d63-4d60-8ff4-d53dcfff7819@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0a312983-3d63-4d60-8ff4-d53dcfff7819@arm.com>
X-Stat-Signature: 4sqn9z6dzj88565judeph6de9zk4zkjp
X-Rspam-User:
X-Rspamd-Queue-Id: 1F3002000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797624583-885240
X-HE-Meta: U2FsdGVkX19cUAQ0ZM/zOPohnMW3okhansz/X8Le+UDwoO6F6ikeLVzJe0JaYNxRdnuxEYohh06AWV2xRdjobEYQ/I1Su2SczNmc8t/w/ldpEvPFyJmQgsmAVxhySiAsFLIfNX0Bj7ofWqnQ+ADUDbvKg1Eacl6GWJbQ49ftReXQXaMTP1uQF/LayB6gbfiYGDUEv+PHZo5llMaJF8NeSGq4y2/kx5VynM4VINEi1Ue+DddW+5vJIiMLdt1cIn+MYNy03cxv323UBExOAVChpVBYWOL09c4PBLV/6uUMtTyN0l1/IGVCdsehTAlFNLpuvHDHxOMt5fM7Y9GEne5UBk7elLAPihcVhMRJFpbq7PlsMdLwkmCzBLxA9eLaQvmYvvtbf7p2O0hzoJbtw2zEJ/ocSknozarqO57vP3k1j6TRsXyXkMnDJMEUBdgbBlFxRiVu5jbnnGYl0u6919PHvR0mpCjXZG6RDUQjn21+hfWpq8iGDoa00vWXmncgUpcIunKFPGAqLSbb+TwJK8VJD6QbKsEw9RIE9GZuW6QkUBBLe467zLyroKNDFFOFoxKRUDRK9/VlqAxbfl+nqpKVWWMeBQBATw3m5mCewRmlDXeLzpHxPZpmRiOvMNk+Uvg5FSBn5Ow3ZIcUTuUM+fQRVflLA9gvT/GVSwdS2SerAcCjaB8h3Z663OLx/HRGNTTgv4/56Y+d2pRGNz3Y8FY6JZxwvmmTJpitNln9RFqg2Si5Yp66NwZRMubJ27hkspoX6hKn3UIKhOu8cQaowk36IYNNPKjcQ71zmerGhO597nzNeCCmb6zTZ1VDDXfOH/LXbBmnqGIAg6bQ4N6P0PAv25ojV4OWGUAL3Fos4LCAQ5PjzpkvFcI2l7d3K7Ayh9IFnPoa02nK0rCESICxYDaLEJ74MmEbRRCswH7R0HHD9sMhlnWP0dKylXIcFS8E/lv+acac8Tm5rEU3Vu3m1r9
 BCbixJ0o
 fN5EDlR+lQ+5C9PazVnruk3dXXsJZ14SbyoEYNLrxrD6HSvbUfI0Udl5PG8DYt0BxgrveTDU7vcgjksxkowpwo2hBi5D85CI5mvCRYD2ZISEFZ6VwMhekiXARqX11+8pSphz4qq9PDkjuv9GvYq7GlMC8s1d3U7ZfdzZnDbCqAhQ2jfRAUO8mEVT62w8u8k8h9dbEqE7f0bRliH0awzUPuajCNUPz2VgBP0ADX+NCIGVbUfk+eTfWjTQGUpUCV35+k43HTkXIlVobLb+DGZfmC+rhaR8EuKkVovirYKzi4TJjcCsezdDU1M8SDx2cxr/OIRP11OdeyXE/faDZTMpnNkmySBmAdp/usAcWe6GwcPd3Uij/6SQUZT8Vjx4ayeKijRqFYUDM/LosVLRfZLO207yLY2g59k7M7KzlRMY2dId2SyE+mipX4ACiH8ajtQcKCXrpyHvwTP3xClurKwTD901MeW7LEUSdbFyk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Jul 27, 2026 at 12:33:49PM +0530, Dev Jain wrote:
> Trivially I can move my diff below the existing check to prevent this.

Yes, please. :)

> On 26/07/26 4:16 pm, Matthew Wilcox wrote:
> > My quibble with this patch is that you've made this more precise at the
> > cost of making it more expensive.  Is the extra precision worth the
> > cost?  You're not running into anybody else's allocation (ie these pages
> > are allocated to you exclusively), so I would tend to think not.  It's
> > like calling kmalloc(93) and then accessing bytes 93-95.  It's out of
> > bounds, but they're not anybody else's memory.
> 
> I hope Kees can jump in this as I am not a security expert :)

Apologies for losing this in my Inbox for so long...

I think it's worth it. Nobody else owns those bytes now, but vmalloc()
doesn't clear them unless init_on_alloc is set. They still hold what the
page's last user left there, and a copy_to_user() that goes too far hands
that to userspace. With kmalloc(93), that's 3 bytes. Here it can be
almost a whole page.

And it doesn't look expensive to me: only vmalloc'd buffers get here, and
find_vmap_area() already takes a lock and walks a tree for them.

Can you send a v2, with the LKDTM test you mentioned? If the mm folks are
okay with it, I could take both via the hardening tree.

-Kees

-- 
Kees Cook

