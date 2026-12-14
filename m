Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0E9C606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SulSwZvj
Received: by kanga.kvack.org (Postfix)
	id 40E416B05B8; Mon, 14 Dec 2026 15:09:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BC636B05B9; Mon, 14 Dec 2026 15:09:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 289C76B05BA; Mon, 14 Dec 2026 15:09:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E8DDF6B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:09:40 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5F6F68050D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:09:40 +0000 (UTC)
X-FDA: 85543678920.07.9A6FAE4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id B45412000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:09:38 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SulSwZvj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797278978;
	b=KlHH/WwSNciVe6nSe3aN5EvDPy2WmnXZny9SG5aABqOH8CWjEsdSeRg0tTWcx1oMXETooD
	id+sjuza4IS1O0SXXxiDTBOyKqZqpcK8dNKp1jWFolR5eJe7qd1ZXFtGR3LRnojLC6mEUG
	YJcqIGdZCeDZSROCW7+iW0LXmBPX1G8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797278978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dgxV6wXC5VozonxId7BGkIzke8LyUbyEWstqSTZbrUU=;
	b=MltCTP2ZhSvzBeT/yey3nDju2Msw9UAyp4Eed7S7H06SJcUNyQyH+QDTzwmb98aTNZM5e6
	ofDGox7K5bvB2M8r0jqPZF42E5qrq0x12IgzJH3D1zSlrLQtENX3MJvFCa6DSQNkvPEGW4
	TCluqXKINdRt12VTXSnp2Smpu5wPTzo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SulSwZvj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 14E91437D0;
	Mon, 14 Dec 2026 20:09:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F211F01566;
	Mon, 14 Dec 2026 20:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278978;
	bh=dgxV6wXC5VozonxId7BGkIzke8LyUbyEWstqSTZbrUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SulSwZvj/YSAKDaNUVBFzKJm6ut2D0Y1i7jS7xR4rRRnpx1HHH+B8IqBoaZs6Pf20
	 pl90oM6oZlyoHr5qFeY0faZfLRn1kJ4PvUv19jsUq37UZ6886cDqFKi6v2v2P4PcvX
	 eHuloBAvvLQ/OyiFldKhalTpHt3HjK+2WohcAHMb1DgTkv4Sbl3XQlrR7dDtWp0BxR
	 etVSQg4idQ9YuPinMxskz3EJhFvIKS2+fTcM9rHf716T4uGa1MDm7itwgJReIUUKUu
	 RTfKOQ3Kt2+p2+mcVSAq+MVcVgVm1kNKoNL/jDrRpYprZ0mFvWNvNfRTYWEosJN6ZE
	 dlZWck50uZj9A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y v2] mm/internal: define mmdrop_async() out of CONFIG_MMU guard
Date: Mon, 14 Dec 2026 15:09:17 -0500
Message-ID: <2026-12-14-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213220142.7760-1-sj@kernel.org>
References: <20261213220142.7760-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: g1skuorktehp6f49gxmz8ztqkkf9bebp
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B45412000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797278978-148907
X-HE-Meta: U2FsdGVkX1/jl/bc2lz0JjBLg7W1J5S39p1422Xi5czBRYf06Aniv8KByGeUqk+xxwsVsaQCbOxmygbd4lC2conew1OsY9u+3+0eNEDLrcTuwdyGyjJVf/YZ7uxDI7WcoXKDgMTpW4ofmSgwD21YC1zT61WklLT+a5ulhSkOY9MGwx7viV7gQf3pyEd/DM03jgBHqAlXcEk6OcuCOgUcdS9eIfsu6K7pUr7orfsWuB3PUV9VwZ1Ypqp6QWDraRlDZPZi0y6X6i2VRHvzbQymDisuqeXMbwotm19vxoJ4vmVcwHvTSy8GALC3zBDeylFdThtdYLC0jAodAPHdhhbtV6cr+XEDin2pp4551YLMDVNtc1pz0jGWpQl8RITfHngZ+YVtqF/1sMbUnr59VNpUsSL7bTUbKrj+j1qaMlcFSZcoQkPLVqgdKsdS42SkxLtsDISqab6H13ql5X7qWh5iootj6v6h0O5s3/l77iWV6w4+wPQJsBiOGKtIBo7+AGNZH1SuVZVz1TaAOwBnf7XTk9p6UkWY7fcsMx7KQAV/gg/kZdB0td7hB5YcAPYueMrmXEr8V/yIxUR+6fR+06rsjFgBFA3ALCAgrjAOn8QQdeEEmbKEqqWPSHe/Y0/jB8Yt40o5foAoFgm9X/kKQ8M8rWIv/ihfO7eeBaBhuzl9TxY797ukdlcMD1EAFLvxM5AcenH2Spdc84SnHMUYWdNeo9ttl1SB5hxClAvyGN4CCLt8t4TAnWiubIen1L585ZC7wuZ0R/NfZORuOZ7CVv5fOriJaZwC+1e53yOdx6AHVH+cLQwSd4phYJFAu1bKl6LN8wJiClqT2l7tYitm5cE4iFA9wtYaqpcIN7Qz4EOhpsKepqOAa8MWUqCVI7M801oJyaPiAUMVU0Lo5lEB3/EutyAK0uYOJIvlikSSEohkm+fslYwDMwBFNQ4S0JPsLNjJzwuaLGbfbRL9rVAYJBq
 H5JT6iL2
 Vw3kxWIciAoVUuJxIXlFOnOlHT1SLMRxiaNMlZaW0e5CXRLCwp5nRHqTk99YGuXFscQb/aVVVBC8zmp2NXm9yR0GFAH81xvkk9IrmggZwfH60kWDj5WbPob8XIU1wuSNeKz6woukxFYuBHoRBSUJwCMuGPGULNP9BfNWPwKUsOAmNQAsI/pkYQdJmWj6O/hz8QmEHHUR91Xm/ETg5FQnxbd3jRDVONDk0RfqCBh+PX7zp03GO3SgF9+FKX/ev0dvw2I8D2hNNU7phpNt5vNaL3wA/eC8LwukLzc8lC0X+By8tgc3Wyffx9J3o+0k59pllQsnU0VuYM9C0qxRvKpBlcL+ScGcCX4WKS0HNzr+DmZ2nMA54mrLWneu0ggyyQtJ+9KS5uYiX/AxZfCCQkJISjqSvV7VBpJsMUzX3XMoNlq2ai5lf1LxO3wFT6oWalHG/v07+qUDq6i1HIwl0my3L+lmlQc8GLkGK5psSqKMtEtaOqyw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()") on linux-stable-rc.git fails build when CONFIG_MMU is
> unset, like below:

7.3 has the same link failure, so I've queued this for 7.3 as well,
thanks.

-- 
Thanks,
Sasha

