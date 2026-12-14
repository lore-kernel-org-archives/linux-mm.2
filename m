Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50795606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tkbPxx7G
Received: by kanga.kvack.org (Postfix)
	id 5EC5A6B00EF; Mon, 14 Dec 2026 00:41:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59CE16B05B1; Mon, 14 Dec 2026 00:41:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B2C86B05B2; Mon, 14 Dec 2026 00:41:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CF3756B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:41:17 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4A375A0238
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:41:17 +0000 (UTC)
X-FDA: 85541490594.15.E1B5CC1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5D97B40010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:41:15 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=tkbPxx7G;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797226875;
	b=GnVtCwpG/HI+Rfu5neOpgex/LCokYL+ErQBebBUzojaTvxXMsr2HaLQeHzFcNqyJVGRMaZ
	3iCCmE2Hb6JthTSP/zvj+G9nbZovsuSvkJsHIZU6Vs+r7jL8xsP6C8lX3cyPCDzKrooEca
	2rfsmPCspsxVW5LeI025YN0D6Zx8Kmo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797226875;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Aa0rOeDapEulBC22SShzpFjc1mdzskDH3cv8lRW1quE=;
	b=kkcE8W6Ssc6j1r6N/Erzec3TmuwGxC9bEr4WjWAPQA7Lx+oP++oJFle8oEr7VgAHg/ac0j
	sECePdBamXACFLGQRT7OcwQuYR/S3lAOCw9loiY3ZNXtSrAR0YbXsOuiJcjBz4I4U9Tpjz
	+MsVer+Qa/irbLKk90DZCqH+PsQjjLg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=tkbPxx7G;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CA7060A9D;
	Mon, 14 Dec 2026 05:41:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11C761F00936;
	Mon, 14 Dec 2026 05:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797226874;
	bh=Aa0rOeDapEulBC22SShzpFjc1mdzskDH3cv8lRW1quE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=tkbPxx7GBCXbx3mL54vqY9Dt1sFOV2hJ2kg24rCgRl+PVcFZk5STenroHpRLI3gyF
	 n6WkJlFkVzZbwFxJJN1p92+oyqJ1e7w4V4Szw0owEM0AtsewzL5H8J5aozCadDqS17
	 0PlStUBI8peIhmPpKk1RyBrTeXadgyuMEb4c/mCQ=
Date: Sun, 13 Dec 2026 21:41:13 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, David Hildenbrand
 <david@kernel.org>, Huacai Chen <chenhuacai@kernel.org>
Subject: Re: [PATCH] mm/zsmalloc: pin the module once its movable_ops are
 registered
Message-Id: <20261213214113.638054148347d35719fca690@linux-foundation.org>
In-Reply-To: <ax98Bvw1etDItVC6@google.com>
References: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
	<ax98Bvw1etDItVC6@google.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5D97B40010
X-Stat-Signature: wmsbg4u6wxzcy73o73uzh8w5aztzq3zb
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797226875-336416
X-HE-Meta: U2FsdGVkX1+8hfhspb1Ay7LXFCDudhi7v7HVYUm79BwX4QFtOnmTF8ps41QAqiQhRIKHjkBL5v7UhnMGQO6ZsPCm/AtjZi78f6rSFPISKAaN+nMBAdnx8N4s+Ar0qqWZXSPcnLaXU+EysVzp2hAetu1CgIG5APzyPM4w3MXyFW+P6gzBzcUBACBYN1r6Xnme9MQOCRxIFgy21stBlbjwBzMIauFtejeOpcROkh3YQUsQqJm16t/SgllXzqdW+NDpiBjk90gcWi5Y/tUwxrkMHNjEvRpp3HfaaBnB1kSyW2X3ZmdzXq8uAEqC51mgvl9WN9j8A3VKIstWJVI899w3m2AougA4YI/gj08DxeK1dAvg0kDLVL306Ha389XE+ZvZiuiwUJKxwssNAaSC+nzyYsKlHcRYkTk9WdIf0WVcgE6G9zPhWq8H9xVnlr7/uCHU7UqTsX36XR90ZXYObqjOdjS3Es4R7fhFAaAEzvRzf9CRFz3GJcAq5vBuiXnvILp99iX3y/uEezWGfkScOZS+5kw/990an7pwyZgO/+VaSuZEyrSePyWbjcQjwhsAZbJeqtxKxyvIUDSEsyG6hVeds110X2qukAYdPQ1l1HbwiKANkXnvPmHUuZ/FZDnMLDpl0uqXgmJbLyUhOsV6kYMWGwQRZUL773Ub5gLJjsv5/jKD4/8xmDRJBpFVtjV4Da+8WEyJD355HT3921aeo9vDXuW8ZBw/6qfl3Va+N7Vpc+DvLBfr1dpFRTIw4K02jIiJ5SJPfpQ6BSktKzNu2NMq/3pl8rQHSZIEwi/pDbcux4nJdao8EBh3FimWYrwCoTVqZh1FJpDAR0Ory6GndoRyWp0WTguHsGVBxNaNln9xpzmZLwA8EidqMPELmBw9/M6JSdiqZosaVk5NL109aiO6j/9mr+5fI9FAAvqUBCUWhgkVzR839GMabV/yI/3eWahuZn8u157t2Ppl1vqL4+0
 zBYLLmWk
 89u71FYUNW6duJew5qGgKpFbalTQ7GAvQ8Dy5jKrct418X2JafjgULZBnRt7gBDnfrrczHgWBLg/qrpf+cI0i5wBLm3s+E1nPImzI7eLrlPb+aSdmg3QJ6LrVbP/Ao9PyIxFZUFEdMqCPHT8QlPLUQKx6VafZQfH0v3qg3WBfjnzp8+x0JHHCbh7/Ch0hlC9tQwdn6mX+CWV76+rVQ53Jk0kXXFEQQWqEcux3HuIX/9f+9IWaDJCVhUXry0Fs3+m2/lD5y0PGIFZefssdWtkW1qB0VYYmKy7FiDxZUXTYB8HkkJsF6BfTGSlXU3Z46zM0D3EYuZQK/xAqdGYSdWrp/gmcxBDdtewrkiZ/0i3MI8llLCURqfpwKPAwjkDUljNSOd43cz2QU91CBAPOXKjZa1RlFRS0D+3Y7iSZhC/VDgMkeRPxBDwhFgLQrLg+7ARe0in35pqB0WpP5Xa3VlUIGEW8cpfw3sepQXIxGllb73/0meQVvfCS59RB8A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 14:19:49 +0900 Sergey Senozhatsky <senozhatsky@chromium.org> wrote:

> On (26/12/13 21:07), Andrew Morton wrote:
> > --- a/mm/zsmalloc.c~mm-zsmalloc-pin-the-module-once-its-movable_ops-are-registered
> > +++ a/mm/zsmalloc.c
> > @@ -2376,6 +2376,8 @@ static int __init zs_init(void)
> >  		zs_destroy_caches();
> >  		return rc;
> >  	}
> > +	/* A page isolated for compaction can outlive this module's ops */
> > +	__module_get(THIS_MODULE);
> >  #endif
> >  	zs_stat_init();
> >  	return 0;
> > _
> 
> Should this be paired with a module_put() in zs_exit()?

As changelog said, this leaves the module un-unloadable.  Unless one
uses `rmmod -f' with CONFIG_MODULE_FORCE_UNLOAD=y.

It's a quick-n-dirty workaround for an improbable oops, pending
something better.  A proper fix could involve taking a ref on the
module while a page is isolated in isolate_movable_ops_page(), and drop
it in putback_movable_ops_page() and migrate_movable_ops_page().  That
needs an owner field in struct movable_operations and is a lot more
code.  Or maybe there are better ideas.

