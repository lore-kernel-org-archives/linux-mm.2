Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BA8C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G10Uv22O
Received: by kanga.kvack.org (Postfix)
	id BD62E6B00EF; Tue,  8 Dec 2026 08:58:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BACD56B05B0; Tue,  8 Dec 2026 08:58:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE9D76B05B3; Tue,  8 Dec 2026 08:58:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8AF256B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:58:09 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1DD0180960
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:58:09 +0000 (UTC)
X-FDA: 85520969898.15.C60EF97
Received: from mta1.migadu.com (out-37.mta1.migadu.com [95.215.58.37])
	by imf17.hostedemail.com (Postfix) with ESMTP id DA76840007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:58:06 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=G10Uv22O;
	spf=pass (imf17.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.37 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796738287;
	b=umEspRbiFpFL/4AXdgdqTAIY71VLTUH08gu0TMI1zder4yr4rGEaXi8HzZsew47LAbv+91
	xUpp2aV6EJKwqzWnxccEK8qFWGdgfKSscpSSH4wo+CSrg7EQV9Ig+Kx7j3x0jdkGnpz26e
	Sx0c3szyRT78DwNOiqihPPacCf1flzw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796738287;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+EOmxOdLUkfoeWIer6A23VNKjk9KIfuM6vr655cW8m8=;
	b=MLpgjdpW7m/sWgjz/TVG0sW+ut83y0mqhpbCjUlc74UVYvRvj3prOpAY29oKMeDmGcEM07
	HGQu2J+T0X7zUO6yRVKXLnlFId7uq0Tg82vtVeHH+BtzN0vsRgrhjaJhlpgT2bvl5uTf1O
	XRznlk2Ro7xyU82C1CWbx5BCPmU9AIo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=G10Uv22O;
	spf=pass (imf17.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.37 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=UQble36XNi2lP2VcUFfibtQyWUr/BHXtIgPzDdm9H2Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738285; v=1; x=1797343085;
 b=G10Uv22OdOsrjNgTsG460ywD5jlX/PFKfjUMMxpzASJip5a2m6gGcVwFv5CzfF0y0/uf8ck/
 lMew/S5c8kyK1SYe1IDZtXj36IAdqpOsfWCQUzTAMS8b+CsfNqMPFgs1fK/DVmogf8Z4WZgtuoz
 G39K6mnEcVFJESUMITNC/WYI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 015fc34c4ed00886;
	Tue, 08 Dec 2026 13:58:05 +0000
X-Mizu-Trace-ID: 015fc34c4ed00886
X-Migadu-Flow: FLOW_OUT
Message-ID: <9e7a0735-3ffb-4b5c-ab07-8f1030458f19@linux.dev>
Date: Tue, 8 Dec 2026 13:58:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] mm/filemap: clear PG_dropbehind only on clean
 folios
To: Matthew Wilcox <willy@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, jack@suse.cz,
 david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org,
 tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com,
 ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com,
 byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com,
 matthew.brost@intel.com, ying.huang@linux.alibaba.com, clrkwllms@kernel.org,
 rostedt@goodmis.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
References: <20261207195856.2262491-1-usama.arif@linux.dev>
 <20261207195856.2262491-2-usama.arif@linux.dev>
 <axcXMjumrwrtxKOv@casper.infradead.org>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <axcXMjumrwrtxKOv@casper.infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: tnen7jr9qxgjkgepo46u7djpu6r6trof
X-Rspam-User:
X-Rspamd-Queue-Id: DA76840007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796738286-65229
X-HE-Meta: U2FsdGVkX1/5c4cJvy5IlD0mFKtahhOhlYhO96fruKTk+ln6mkyUUWsx6A8PD+Sx3hZiP2FwYOwR8+6BB+GxCg352QTjmNvrEgzn6S38i18ueSZbjziLDxVdZuc7GKcyKeBqehA4yPoW4avtVjNreaCIXhWZkZ6loBcLFgD1a4iZjeLoAaGtYiQInEj8OiG8NVEXIo6MNAJF64lldLm4ORFK3v5aAfeh7kVQ81JPQqMVmWJSTJN7090t2pdDcbD49jQnOiOgJP4Pw7ZX1ldXlbTLjM9RNL8mzXyjRc8tNz3F/JoB9dw5+ZQMoncxDWc1W2R8i13N/ibrEfW+FpNJjig9CLP4iliMPiX6tabMxrTVMRT0gY7RNTTl7D8N0Q/LKe1GJ8yaM7SJERkediFzyys9mZmCb8gsHh55PBAqfhUemyHMnpT9uw4EAr4lvLZViXXnF3CJdiQAB1Ss23hji2FKjhRM3F54nzi9mUAf1LwtcYbhTzWMnw9EWxAbfGRdYtMalf3D0GxmgKJ9qZQ9RqCiB2/9MgOO64bBIlDB/pQcU0lQDHvR5EVzd3CAmv5dnA+jqujCy8TEf00wX703Bw4dqcjwvfREhMx7UiPklFEY5acKKSUmMhCCmiR2fV4zmdLW0rid8fKrDU1TYEsFuOtQ7rIW1jzPpN+/6e/Ip2s6mAB9iuUp8dWt/ewIAmLsBCs+xP3upxVY01+yEigYquNWNAjoXy4dsxirDNR88C1WG4+kMGvML3XyNSJZzjzpIcm3XUrrU2RW8FC5szNgK5sREJEQgxa20x2mswsV0G+aAs/iPTqzsBaxHybrjqHuvZMDBuE5tbZY2VjJIBoFkqaA6HfMPOAkOfhbAceLq870aL4HAzFsvtlX1S/QWqMJEC/8R0/riVtjpMgSIKoCMT27xbkZikGIMmjXKf9Sc9t8YijeFowWxG6CYeCY+9f3ar8uaVDWHQ2mNK2P/rY
 sJD7ZFWl
 kxvGeJhh1k3zb5qBFl7yzGfgIZ5dB8g6PTO3UARmxpkcGOEbEP3Dgy7k/7DR5hA+Pq9P0DGJOpRG7PuoFkZtG5kL+yVYjHTOm6XvbbD0TG9O+zIMjJO46U7myEH/IFECUhBq8wveGlNoOhiJ1a/Tnh9kzI87w5V72iq914CIDnXL6DWmyYEAbJvzUgEtt5qN7uJ60vdAXzdc91JM4kl98xDG1k0VsiHCBvbpujzgcdRjECagXaYCgY5OKyQfz2v32ke8vZSBiyCFWOzlkLbsoFmMaASkbfe1FTq/Tf8bRRQahVoxsyPsHWZEvT3+pws2ABi1ukazl9g7klyOb9QRlPpEPKcEm/8pariZNtJheWcY45VM319lDKuqS1GwOC9OLGxfnL2QijBmuIomAMRS7B9bOQfc14tOe1jvYPh1AeXzYcEqMypI1B6lYd53RLaxkRgMxYmpdNi8XvoONNaqVHZunBQ+yd6wB/mMpQ1guimMvI07XxdkJxvaUBieuxt8DJlIhGEg3RZtOnZ1tnoy3WJt3q+ZJFfwufGBL5E8/JGPKsm2ZOTXL1hHZoNUB2TzYed6j55zLAp2kX/copjImF/ew1rT9wnah9eav76NZgfLRrOE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07/12/2026 12:29, Matthew Wilcox wrote:
> On Mon, Dec 07, 2026 at 11:58:05AM -0800, Usama Arif wrote:
>> +/*
>> + * PG_dropbehind may only change on a locked folio that is clean under the
>> + * i_pages lock. Dirtiers set PG_dirty before taking that lock to count the
>> + * folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be counted yet.
> 
> Don't leak so much of the underlying implementation into comments.  It's
> cnfusing bcause there's no mentin of PG_dropbehind in the function.
> Say instead:
> 
>  * The dropbehind flag may only change on a locked folio that is clean
>  * under the i_pages lock.  The dirty flag is set before taking that lock
>  * to count the folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be
>  * counted yet.
> 
> Except this is miserably bad writing.  Instead:
> 
>  * Both the i_pages lock and the folio lock must be held to change the
>  * dropbehind flag.
> 
> I'm confused why you mention WB_DONTCACHE_DIRTY here.  Maybe because you
> used to adjust it in a previous version of this patch, but does it still
> make sense to mention it now that this function doesn't adjust it?
> 


Yes, v1 still decremented it when a lookup cleared the flag on a dirty
folio, as the code before this patch does. I kept it to explain why the
folio has to be clean, but the changelog covers that, so I'll drop it.

I'll use your sentence (Thanks!), but keep the part about the folio being clean.
A folio is counted when it is dirtied and uncounted when it is cleaned,
both only if the flag is set, so the flag must not change while the
folio is dirty:

 * Both the i_pages lock and the folio lock must be held to change the
 * dropbehind flag, and the folio must be clean.


>> +static bool filemap_clear_dropbehind(struct address_space *mapping,
>> +				     struct folio *folio)
>> +{
>> +	unsigned long flags;
>> +	bool cleared = false;
>> +
>> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
>> +
>> +	xa_lock_irqsave(&mapping->i_pages, flags);
>> +	if (!folio_test_dirty(folio))
>> +		cleared = folio_test_clear_dropbehind(folio);
>> +	xa_unlock_irqrestore(&mapping->i_pages, flags);
>> +	return cleared;
>> +}
> 
> The function itself is fine.
> 
>> +/* A lookup without FGP_DONTCACHE keeps a clean folio cached */
>> +static void filemap_lookup_clear_dropbehind(struct address_space *mapping,
>> +					    struct folio *folio, fgf_t fgp_flags)
> 
> Indenting to match the opening paren is a mistake.  It forces a
> reindentation when function names or return types change which obscures
> the mening of the change.  Just use two tabs.

Will do, here and in patch 3.

Thanks for the review!
Usama

