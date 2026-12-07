Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D653606A684
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fa8i4Dox
Received: by kanga.kvack.org (Postfix)
	id 7DFF36B05B4; Mon,  7 Dec 2026 17:22:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78F7B6B05B8; Mon,  7 Dec 2026 17:22:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67E5E6B05B9; Mon,  7 Dec 2026 17:22:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 428476B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:22:34 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CA7711A0531
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:22:33 +0000 (UTC)
X-FDA: 85518612186.03.490AD2D
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf12.hostedemail.com (Postfix) with ESMTP id D96AF40009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:22:31 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fa8i4Dox;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796682152;
	b=GI5Z//IBNjnJKRxY05ibauuAR/65Ss0afI7DLV77PqXExIOTk/DFQKfxsI4dimH05/9WE2
	5Oa+AJgpgmnHqn4lmNcKDlpPoMJKxNgTf8Ku6Bj4q74UgBGXxGZXQFMLH441/89vLYfipG
	mUdeitsp7eQEvjtoTxx1aNErMUTlgFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796682152;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
	b=wA8a/35CTacW018qwhBHcvvzzu8MUgvLfOLMeYDWB7/kTDrVRGC+4E40VRXFC7Ktjx77bk
	dQMXTzxKjDJnoFXN6PAVrz+t+eBIut4yEsN4pWWf2TbiOh+ymOWcLkB7OKa9jGe6FIijVR
	Fhxl2XKDxksLHlyWH961cOI29YfI7bU=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fa8i4Dox;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso3371414f8f.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 14:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682150; x=1797286950; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=fa8i4DoxKQPgXY30RywUlGhd74KqpBixYa56gLQRXdaIG1APj88M3PqXWS96TWSkfx
         aZZUDJWLRGo1T8c+dxsPg0gGaehon6GMLq9GkkIWPhIxXBpsYdbB7wET6ghIc08c3Rbs
         2lz+YdxtaS+NkHIN6BxXv+8O2nwH+G+VEt347evFCRArFtfbl+uKTFtwDg4RNud2Ri2j
         AoATqyuOzX3QgyJa0PQ7eCK2UlrLvUchaTRkSyz/FEF+mZ95gLAYJt6krIU0gBAbx0z4
         Sv7KP/9JKqwY7w2i//XAGIcwSqIpjILUqRzMav4E10x0g3QczLyENEDVrPCVTWRHvzxm
         c55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682150; x=1797286950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=y2Y4pabZVkUC8fXw1Hy79BfdlUPCny06bLrQfCb4JP+1g/WU5qxDWzoleuLVgU90pk
         qnHGSqGZ5owcz0hd2JyUDoG/xbtHLJpxl9yfQWlYsapDqXZa3bhg4BygYE7V0jNbsEAT
         takWM8todIFrKBqAxLSIDIE0iQl6A628XzVwtbKN0zJspVYI0/hMDoRIONJbL+zpuPwT
         VGpdU/zWlc0xm4duHcsuAz89C58iFlA9E93FkuVeeMc5EORhxs3P8/S7e3LX1zJsIMp9
         ImGl+pqMWId1v0DifJaIMJfNUBVICPv4/CxA0vIsAI7nh3j8Bl0pRiETMK+vmsy7PeIq
         K6oA==
X-Forwarded-Encrypted: i=1; AL+hErEv/BeOR8hkY2sXhWMTEfhpKwWuaZ+WBDcxBwrrITGEguSjm5w5+80tIZRLRjr/ziRf0o10sM6K9w==@kvack.org
X-Gm-Message-State: AB4q+uH6D2mI0n1uyXHIoZy98krqk9NbQCf83Fe2QAF5FhfrJxUZlSv7
	lmflY6QZ0c+Hpx+pnaAJcptgAP5uF8/fgVEWm4+FRnlevCxLMg6Jq28O
X-Gm-Gg: AZFdTZd9rRTxql5XAdujdsrLYPKrdwvS+lTudQ6IwrfUURy62tpSk//ISWMcyfjXtw8
	w3XMRhxbzgAtMmHcUbCmBjDXJzWF+VkgwGIRhSnCxXGYCCmbvYFxf+w1WD+G6G8eQEH29pdvkEr
	BMk55BETYucClcfUUbh+ayPG4GzuvwEE9Rwp6lbYfmfQWP+/Vcm4S89f88VhH8wvUMGj1zqtoWC
	TwCjPgJ50eCfKkJIvt+2VteoIkyix2qB8PN3t4+SdqMnC5qofX3FoZxYFmx3ANeETcPZM/5GOQx
	6NmWejmRjVd+7/Vw3gLhaOPRERzBtPMd1MpciEvF8Z0d+0KiENeJhLU2sUWfCNehRJk0QqR+d5N
	4hWZMafkNymn+l816A8VBOBkePdqbSYtnD2WN6/7p3bAGbfEj4bTPJeVphnE+vv4sOAD7UADCuY
	WiajaELwXuETcTwLCkcK+Rc5+tI1H/J1xzfL358+06H27AoI5CTb6vjaMBgEy9ALnhvVphJ8+Rq
	1GN8CWIpmZp4u2IIGVofJxK94eFTCTdjS+u7q6l9sIppvSmMPcz6viog8CEm3p9qvOhLMD9GSfG
	2O6yLBprKLz620gCwcQztjzLUVAixAkifVj0PZO4SgBdAlWEdp/TArtWOXwFwTk0
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr22736891f8f.49.1796682150328;
        Mon, 07 Dec 2026 14:22:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm25251606f8f.13.2026.12.07.14.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:22:29 -0800 (PST)
Date: Mon, 7 Dec 2026 22:22:27 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, linux-mm@kvack.org, Adrian =?UTF-8?B?QmFybmHFmw==?=
 <abarnas@google.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Andrew
 Morton <akpm@linux-foundation.org>, Andy Lutomirski <luto@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, Brendan Jackman
 <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand
 <david@kernel.org>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, Lorenzo
 Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal
 Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley
 <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Russell King
 <linux@armlinux.org.uk>, Suren Baghdasaryan <surenb@google.com>, Thomas
 Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207222227.0c03ae0a@pumpkin>
In-Reply-To: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	<20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
	<20261203104925.77590A0b-hca@linux.ibm.com>
	<axF9BESVLl_aMnLm@kernel.org>
	<3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
	<axasUJOknSdOWZfc@kernel.org>
	<20261207154905.27838Ecc-hca@linux.ibm.com>
	<axbcpoFlFd0Rrliv@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D96AF40009
X-Stat-Signature: grxsehmij8eggrudmbqu6pg9hj5huxat
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796682151-846000
X-HE-Meta: U2FsdGVkX19H5GX2hYfTkctcddCVPg2tpPjKFDYmkUEIFpjX+jff3G2LjGhbxVNXCektMDHue50C+ZZTowBydmZVFIfzAYjO/4TYZeTXZvnDnWldCYsK6aPdQ1CMuiPhhgQGv7qBTbirwVFqYjb+RBRCr7Dg09DGK6zgsCEnbvOubtNJNWJ+UBEMlfIN/CoNqHtgj74gpF6mJv1gJGXrvLBI/6Ze0F8Wl9LM98JA4jJ7xN3h72X+YUrGr40Rw5Dop/qFUtEgvKvT+Z4L049z/TGjgVbGzxTau9i2+PK8jUt0c275bAtSgsLA4N7PkoDBZXEkZLfFFRR3lko+ZGziJe72iq1/I/G6CAgiqGqtzr/lAYuifoX9NYhg96/+pbQk/Y9RO4W7xdwPA62x1YrOFmHB3iwvt9cLj9KJKBNMMmfxZi8OjVbgEwCA+QkQziUN0ipEF8mb15MdM0mxQKnDCBg6/fhyy5CfveIw8qpGaePke5us5nagRoAHAhWMd7xtFIXZcwxrSRVag81tA6xX3jgxqtMKyhEkMfygu5qL6EJPIfWv3HzT4f2rwU03Q722Z9cgDpTRtV6+0zSybo+RByrcMi0v9FBPkrPx8Lhx/EgZcu07gtquAazi8TmD/QeFeFVhCLVvhDsE4885vQ0H8d21DFN8pESvqVZKxTWHvCZYojChd3OLk3y7Lrw9ymg4jItPAg2ThhkiEYxWHkbqaYMpZzLcQs5yfIaCvrOQxmd+aBMcK9PF7f8KDNw0SQnZiurI3ZeQ3JOuUa2nq+FLOhxGPNDjOfqyUFSLhLd8UIIcxQGYnW8BQL0Hu6bQXgwZiXHJMgcg4wgPb1PNFzEQLqH+/zQfuRJjmQfkM+JoeoiDtPhlCqgB3Xd6+bHzSqTpWbf7wAjF7Uy31m0CaHsSzMt6LdMny9ZRR0lEk956wCnlS2J2eo2LyXvrw+6yYsHnIG5rGs/mrgxss633288
 3291GMoo
 Hj48Y72GLl0C26Qx+fI/hVKKk88R2tBXeHhhdfReohrvERzvdlFr8AWusbDIgzujdNXHalbhJZowR/mtA6B9VXC6jYIfwRdJSDZGJpjHu47W9JbRJT1lVfYE3oSYjt1b/6lydCExfBQg8APpPdZXPDbQvVUjqwUF1hAavZ7nbyKtpgKTd8dsUkGoPxBhaajEguX36v19h0hTJtirBdfw4muHWQTKmnw5ZfNyoMu6Vb2tl7LyN5CW+UyYX9/ojHSg7dEqJRx5V83JK1JojGfzitc8pEls7E7bughoqMQ9/Ajk5PpeVSvgfAObWL+7mnBOg2ZpGhREBZz9MBv2bdGWeOHwJsajYLwnX/8cghGIskj96+eKOUtsRh8SBQX14ljH/c5EfG9G8iky72y+WEyoF0uPdBHsiPkrv5G8S/Cd6cRNocax1NyGQPJ639oMU/YwNH0HD7Ra/fJPBz+yPamjA5DpMIIVCRjjwTopRosiZPnGwp0H0o6oCnz4LU55pt7wyL18LjV+dvXNqa+etqee/0HGjhUzGvtD74+G2moHz4PZwlbf/xrUyqbmkF2MWJVmJdIjaQIbTcJ+rzOPBMgWPLX+JgqZA0HnltWX9ROXdEcyAiRAQBTkBPf/VSm8yBg/u2zkXQV9k0gqVZGk64bF7b0IJmf2gJxYUiLWHJUbDDaufank93w1rRA0k+4JMixaNcrtUnusA1hTVr3nN7gey2VxI0cdln87bzJhk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 18:19:50 +0200
Mike Rapoport <rppt@kernel.org> wrote:

> On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> > On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:  
> > > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:  
> > > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().  
> > > 
> > > True, but the essence is the same :)
> > > And I like RISCV name better.  
> > 
> > s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> > would have been named set_memory_ro_x().  
> 
> > But maybe it is only me who sees some inconsisteny here :)  
> 
> It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
> single syllable :) 

sphynx is a single syllable, rwnx isn't that different.
It also depends on your native language. Never mind Eastern European
languages, Welsh has crwth.

> 
> Do we want to vote? :)

Pink with yellow stripes?

David

