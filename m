Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B28C606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zQbce0oY
Received: by kanga.kvack.org (Postfix)
	id 8C2CC6B05C2; Sat,  5 Dec 2026 12:35:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89A9B6B05C3; Sat,  5 Dec 2026 12:35:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D85B6B05C4; Sat,  5 Dec 2026 12:35:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5BD766B05C2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:35:44 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DE2601A0674
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:35:43 +0000 (UTC)
X-FDA: 85510631766.14.84EC187
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2054840002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:35:41 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=zQbce0oY;
	spf=pass (imf11.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796492142;
	b=FV74snXEUU8NRPy6AzdNoi5RK1+x6CaSE+alzSpNhzJz5n4oTRbQqD0o15KBnMaNGExpSU
	S3jEkAtDGuDAFcc0t1Q6GjxV+PplTXy8RCNDXkiydSI8xvNxSr4hrDX4myW60luV7dJn59
	Ni+OjF/GimQmfRSY4kn7MHEvnhLdB6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796492142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rLIvAhqcr8Q+t+jGYEZL+MK//MP5twk1vBRS4FCUkow=;
	b=n2NRV/hMpaJUiXO0UGOf4WLUEx94vQRJ2pYVDGhxRkzFIYz3J/cQO+H1VldTbQnfvvQjUW
	//bOMlRHnzJPiyuPT0kHvX1Ynlr4/KmVFO7yk2WAAarZFmYagW80BKLt6Suj7DFR9A+9D+
	+b2s2KV4GLyp7zErWBOVPSBFyuvHHWw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=zQbce0oY;
	spf=pass (imf11.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 85E2C45164;
	Sat,  5 Dec 2026 17:35:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6F61F00936;
	Sat,  5 Dec 2026 17:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796492140;
	bh=rLIvAhqcr8Q+t+jGYEZL+MK//MP5twk1vBRS4FCUkow=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=zQbce0oYMz0qpumkS8xtqXNpGusb2kxtiAnUksPzXP43bIx/Drxt69qk4ceQV6v3y
	 i1jz3lm9f9SpDLH7EP7DxYJrpc3BDDWoowI3wNYIXndzWHRb1tFG2Z2yRq7OXumKxX
	 tY00OvoIIPBUTFQMjZgcQPiwwx63WF6KKs0qVTU4=
Date: Sat, 5 Dec 2026 09:35:39 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: sashiko-reviews@lists.linux.dev, Weilin Tong
 <tongweilin@linux.alibaba.com>, Breno Leitao <leitao@debian.org>, David
 Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH 1/3] mm: kmemleak: take kmemleak_lock in the
 disable-time object cleanup
Message-Id: <20261205093539.9b779d76bc6849a1ffdcdf6b@linux-foundation.org>
In-Reply-To: <axPpToUdk5qt-1ax@arm.com>
References: <20261203152515.2270778-1-catalin.marinas@arm.com>
	<20261203152515.2270778-2-catalin.marinas@arm.com>
	<sashiko-outbox-250094@kernel.org>
	<axPpToUdk5qt-1ax@arm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2054840002
X-Rspam-User:
X-Stat-Signature: whyexog8nkkd1fszfk6zfq5nc8hxjrpk
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796492141-68460
X-HE-Meta: U2FsdGVkX19+xabtvlJ622v8XWYTQ93i3NxBGBxcgobq6btKqvGVIsZ8hjmuwrZKibVAzztf07NK/varelulnvneuKAw8HXsGITZs1Uqq8lrx7ooNas1JPrbzGAsHVvqWiBZGtxd0oNFU6TXyWllGgmdf8N1fcDbV6Vc+9dHYaFqS3gAjTLUVaDjvmqWdiKEUspjKZuFdHMBErmJKErrRU5moQzMMdhlxd/zxn0XSKM1oZLAKEGF+m329n6VJai0O8jiyz29SDQ+OZ0lBBia9HMGHRWbwxOWk8qwXOmN6Ag+ih49wJryzBqiqsO2uw4C5ACYGlUtzcIKpVk5xUvz9m6Y0C9lJjSYHZK8dSZWyYd9q9MpHij+CyPUoVAoIujdEvwK16qdGMIxqiv7u5O61J5IuT1H4viSqePVzQGyCxMbcmGI473ghkflV4htOcVzBXfUN0ixqM0/44GWjk7NkeKAHn2OhCeCeLo4+R5MQpTd6K5HAIJpsu/4a3ZYacG8+T6aAAAnwl/6YzziDh5C0+20Huu0nhOzkcELNv3CWdLP4+V627XBIpuMorCmV/YVpJC7lLabuY1sviqbbeyp8X8r9VQL+MTYTk6IPm5aeIIhHogrk7RwQeOS2iGladTFAun9M86V0sNtu0jojQ3WL9yziMhL+niRbwb9b/8w2G+Xi2OyFBlE4yngQULecvGBbbj6WfFsjOH7FBgTgVpBL19RiNZW+iqQ0lenN8gixMvG8ebfSfWNgY6gSrvvvKQyz5VrK7OCPTGNE/cM241KR9e+SAbrqAsISmPJ30gqBnFm+hwBtxre4W+Zo99J+YOc4VVdsImwqlkacR748ngomDTvrIea/jt+tCYxLCfDqR2N3tGGN97B9K2qgUnRki3GBI3lTWL63WoSjYXAxioWvLUBPR1nbsyqYkoEpQLUlkLl7TOPvz772KcAYh1+nyBokibeS1vV0CKvDtmuCTB
 t+q2+PvJ
 zJ2lUBP72x966FUzPWo4vbY40/jexKqXt19CNmtJQtIjG2zNIwmG+VGZKCULV+NBRIkI6laI+4GsPDCaGemMOc4of1lsFykXV+T9HK0B3nSXXZWOC6/P8UhEPKw+9IehyJYDq/jHcWa8/1MfQr1WJVzdH2ihaChMauaimCngR0Iv+TQyIMye2nYCagttgEdhTEh9IqHVlU9k/Q720rX+M0bkuDP3en4YQyNJzpwOn/TU5aHGu8mdr96OW9znxNdouV1WxHCY6E71sd87jZH4rPbx1VaniLLPpWvQ5474GmKIlzil2kQHnAtgqawkHBOM4TD96MqF9x+9X+eEL8ktRj9OjOMO7Lkuy8df1Glepd/Pq2RmVt58JYBp+9TQ/q2Yibaqc8i1+ZbmV95vWSrTnAgA1LeYh2AKJg7qeRe1J9OsgxT8DkK+ISH76ZuL1gK+kSTx6vo2ZSlv/qmF0pJtcykCob5H1SdwOQlk6+i/aYj85rj7x+uA0iS3tZPSvtmGoAPAP4th24vyY24S3aW2A0VJ3m1YM6zRxoMjJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 5 Dec 2026 10:37:02 +0000 Catalin Marinas <catalin.marinas@arm.com> wrote:

> > [Severity: Medium]
> > Can this loop remove and delete the same kmemleak_object twice when
> > DELSTATE_NO_DELETE is set?
> > 
> > __remove_object() skips list_del_rcu(&object->object_list) when
> > DELSTATE_NO_DELETE is set, leaving the object at the head of object_list
> > while still erasing its rb_node and setting DELSTATE_REMOVED.
> 
> Thanks. I'm aware of this one (already saw the report on sashiko.dev).
> I'll post a fix next week (life was simpler pre-AI, I thought all this
> code was race-free ;)).
> 
> The race isn't new and Weilin's patch ("mm: kmemleak: serialize
> disable-time cleanup"; now dropped) would have hidden this specific
> report since the cleanup held scan_mutex and the restarted scan thread
> had to wait. However, while digging (with Claude's help), I found two
> more races in this area between the scan thread start/stop and kmemleak
> disabling.
> 
> There's also an unrelated, pre-existing deadlock between "scan=off" and
> the scan thread waiting on scan_mutex. I'll post it together with the
> above.
> 
> Andrew, do you have a preference whether you want the fixes on top of
> this series or just re-spin a v2 of 5 patches?

A full respin is suitable, thanks.

I'll keep this series in there for testing and add a note that an
update is expected.

