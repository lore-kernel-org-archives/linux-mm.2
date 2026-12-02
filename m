Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3A92606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt5ELcVH
Received: by kanga.kvack.org (Postfix)
	id A4BF46B05E8; Wed,  2 Dec 2026 08:50:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A23326B05EC; Wed,  2 Dec 2026 08:50:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EB4F6B062F; Wed,  2 Dec 2026 08:50:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2EDE16B05E8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:50:14 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 868F5A032C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:50:13 +0000 (UTC)
X-FDA: 85499177106.08.F6B23C4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id BF5AE120005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:50:11 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qt5ELcVH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796219411;
	b=K/RNEp+n+EhXfL7x4r/0CUzjgKqSb1PvC4qipzIygwOTumpiip71J4Wc7b3NZZU1xfiBD1
	L3E7kndzb+OY2KOPkAb2j6t6bVmSj4FWeaexiT5Ry41U15Kj2MQ2kMHdAvT1vnzwtNAsEQ
	TA3g7f9+D0spWJ8a7FLbT4DjaF+/5I8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796219411;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4eSR8RA+gjA8kgrrIkP65h84F6ahnBtvaIOgOZgx5as=;
	b=sA7Pc/2oqR7WKIg4DoyYAsvXf0SBeWoesWuZbXSEyJa31rJICwGHfLOwA8K1qwX+wlnPKK
	tkKIq5GZ1BfHjR8W0B3V8OC+7oNTqQHtymnWtwxQAR+LcBKEYppKMZi3hdtx9nH3YwcxdV
	O99y0WJt40qh3FfEt0yXFF6fX53S++s=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qt5ELcVH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F170340AB8;
	Wed,  2 Dec 2026 13:50:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 132FA1F00896;
	Wed,  2 Dec 2026 13:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219410;
	bh=4eSR8RA+gjA8kgrrIkP65h84F6ahnBtvaIOgOZgx5as=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=Qt5ELcVHJU1nLdR1FRrnFc9lWufpsTKlGHlUiBceF0N8qmYG979XsRNu3ByDybBYm
	 zmUGsZdARZd1tgapSc+06h10Hiec2OjtFFavsOCb536BiN57LSTFqEMhMB7YijRKNc
	 uiMAupguxX/y+Nczjd5VCBTmrCudLzVLAgsQLct73nFazsS7JN+4I3FOjvU2uoT8EC
	 HGOZ86sQ12/3PT1FfkT9FuGEUuzmeNX9SrCe0qL77OJ6wooaYzBjXtRAgVwtBIH5i4
	 GiOQ6hUI/7dMO5R8LGZBuDw4IsHT3B3AkjXE58Lc2TIeoGJCbFwxO/n3c8/YMNLxwa
	 X8Tbhj4UkIVVg==
Message-ID: <7a9950f6-416f-400f-9895-ac9e2fa2fc72@kernel.org>
Date: Wed, 2 Dec 2026 14:50:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm: free the swap slot of a dirty swapin folio
To: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton
 <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Barry Song <baohua@kernel.org>,
 Kairui Song <kasong@tencent.com>, Chris Li <chrisl@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>,
 Baoquan He <baoquan.he@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>,
 Youngjun Park <youngjun.park@lge.com>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>
References: <20261127142357.1112193-1-alex@ghiti.fr>
 <aw3AUYhqsYnYUejg@devbig011.atn3.facebook.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw3AUYhqsYnYUejg@devbig011.atn3.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 863kngbwt3najuszeubnpzoxi7kwipn5
X-Rspam-User:
X-Rspamd-Queue-Id: BF5AE120005
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796219411-546426
X-HE-Meta: U2FsdGVkX1+dGOc+HdC0MW3MmsHNmZIQshnMj1FeDs6QWM0k5PRR//kt+R4kDuojLQdrNj6KHBRa6zXMScX3jYv99TvYL5hTNdkedpFlFeTAJ3K7uLbLEVENgcvLhPkXIDtI8valyt/ndO6X+gbTwnKOzeDB02ohR5ycxvN/F9kekF6M/XyV4wOPaqUNJ1dqrlkGRarqvf43YG336lGB51TKKqAudZCAyFw6ftMQZdX34A7fxzBUf+jYHFZVrty2tbispQs/VBzlFlEdP9LStRIkPs9Y3yCL9XUC1FLbxfTYMysjFe8nZnNPM2Vmhm6x9qtuM9y5pw9HyLk2u4gAwwD981SmKKF4O8wMm6vILA7VBotoCZSqP221wWi42qQieVtjyk2JXW9pXn0s3aCswCEbRMvaVg7PCbRMhHu/FKv8rFAX2fZ8RDbThy3/ePQFErN9q6OoSYb+lPan8xorOjEN854lj/Dk6as1rSmD2m6kxPE4sXvPKE5ZZ+uVizSW1m5HPhYDU6U8d7KG1pfeZ+8qy5rlPNP+hvRNPqNlNVZeFZ7s4V3sz9BFtcMEL/MIgBJ/S5B30IW4lcRln5ZRoRqKjWplDZ2DrT/ChGCXiQGlSVLCA5AXkz4BjV5aODc/NjgQOokMFc/YkMX5lPLKRO4zmSOkaGeer63Hv/x/FtSffIOlAMA+xMHQzJ3WFTHREZmYkCcAtySx6/KZV9UDyi0nr8c/hJFcBiivjcMp5010oHaecjPt9FWVehDCk10S/QZm7B1qdyO0mX7iNrtBPu4kR/7cQ19mVJ2dBikuoBcu7f86O8slGaPnfKFFE7Kd1nS/wQfg105/owDBh3ddTgezWfHGLBtvoYwr7fkn5GDpPmc8PYiExJXFSu6/5RsCvb5/NFQXfJgTFD9R7YAIA/jXS/JhOIJ/8z4GTASoOawqUezOfx+q5OPMXqUn5P+HgttHFB/3wFzAE85h4n8
 MHrlMJYh
 gxnZckPP0ppAqcDe2W8ASGvPk5ihWNZ3iqaB1+hROgRdJVHT5bMvs9QNVgfAxMkB7kWVyGm2TB8mx2HohpaXhoDUbQjadl8PZknjw4uzMc2lL27YRtS2IRfFVOybW1i3Cq+5Bj/SCLvyehJz6egyqVBCVb1Gs202/QjlW3qgxw2qN/t84Y/EdbmBpCJq8OVvTCUpZllSEV5zrF0Y51nPqNKrnwQPB1JRg4lRV6iwhKfEgQwjqfZoLvSiJfTefunlHC8QOkYQpJSQWF++O3I/JDohglOX9i/M+/uTNn1yU3gcRVAWMADTHZBsFXd4KfIeEQVXKzRC4UjqsdeZkufnVZPeiz8SJenkw/nAh0twZe247Pfj/FHTsTaTS0GrRH0+u8T4jffGtW6rfV/nLVDgsSydNv313bSpdKF7fiEwTGrtuZ8hqQh2rOlrSYVt0X75h2qtITEQcoZQYPXrJjra4+oTM6zNDPSzYcToVtO26lUPjS4g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I'm not sure this comment really helps explain why being dirty matters
> here, which I think is the interesting insight captured by your commit
> message. The idea is that dirty folio == swap slot is stale, right?
> 
> What about:
> 
> 	/*
> 	 * Free the swapcache if the folio is dirty (it has diverged from its
> 	 * swap slot) or if an exclusive write will make it diverge.
> 	 */

I'll queue it as is for now. Having the folio dirty naturally implies that the
data on disk is old and we need another writeback + cannot easily drop the folio.

Thanks for the review, appreciated!

-- 
Cheers,

David

