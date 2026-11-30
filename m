Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77FE7606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbCHwUjh
Received: by kanga.kvack.org (Postfix)
	id 750076B05B1; Mon, 30 Nov 2026 14:08:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 700136B05B4; Mon, 30 Nov 2026 14:08:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63E046B05B6; Mon, 30 Nov 2026 14:08:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 431A46B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:08:48 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C2060160858
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:08:47 +0000 (UTC)
X-FDA: 85492722294.08.CFC6BCD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 116A6C0011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:08:45 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IbCHwUjh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796065726;
	b=QeTHm7+l540vhiiiVBE7hrVVY9fQ7dwgfsNTHKTHRdQ4U/Gw/kvuS1jzwq9SJQbVOrlzAg
	L7ZNICUf+12X+C8JkMIrSwBfvU5IIXzva9P2bvgFqpNRiXXfjJOXJFdJjEFUWtDdW8jODk
	UKh0tmFCo9JDYAdn+3jL7BxmaM4L0jY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796065726;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fm4IcTTdyjuxJaTyB3zRFIJvg5nwpEmJwLlA0K8itEM=;
	b=qDNVrPaLSbCO6X1QfhIw66tqEczHir4ApjmJUIxzGY4TbX1cK1LzLcW3YKERGu1P9xxOZ2
	tSGvO26Xr91pq+8u1jj4YXOxXuUd17YSrMEOmoSW6uTnuAApPuAXdUJCCInjsO1XU/QLgI
	Tdb8sy2nUOEU8+tqVDFtjVgh+bYUG8o=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IbCHwUjh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED59141A23;
	Mon, 30 Nov 2026 19:08:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DBD01F00897;
	Mon, 30 Nov 2026 19:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796065724;
	bh=Fm4IcTTdyjuxJaTyB3zRFIJvg5nwpEmJwLlA0K8itEM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IbCHwUjhwUj9OHBxg2VkZZ1lc2i4RwUgqWhgJMl0haan2awwXpF3VFVYBaDJjkMmd
	 /BT+9Qd8Vowby56qlis7ENMqGE1Cfl6x/fc0ZMnlc7I5piWQJzcCzH+F7x6jbYXWvq
	 H9HSSw/s2UZNh2JyMuoKXxBp94F+cglxIqM2Je6gD861kplC8oDLJRaHeuhfQhRoQn
	 WsC/XqCM/72XOIM6z1J/cEU3xrY6X7C7orDHTiLWzGbW7zye7vGCIegiGdt7ELHy34
	 Z8DUqjp7dmT5aiS0RcgChfM2a544fIKfzuO7QsCeIoqIOZXip4jBKj621GHFE8iXlZ
	 goagPbJlg5bMg==
Date: Mon, 30 Nov 2026 20:08:39 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: Zhengchuan Liang <zcliangcn@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Davidlohr Bueso <davidlohr@hp.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/hugetlb: stop hashing address_space pointers for
 fault mutexes
Message-ID: <aw3Jt8z4Ohkqo5En@localhost.localdomain>
References: <9a97a64f7e7aabc668499c426a2417a77d13a2f4.1795587203.git.zcliangcn@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9a97a64f7e7aabc668499c426a2417a77d13a2f4.1795587203.git.zcliangcn@gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 116A6C0011
X-Stat-Signature: 4ez4jurxdzejsxiofcrq71fdjzz9r8ib
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796065725-396023
X-HE-Meta: U2FsdGVkX1+5biq7d7iwZNvfuJ5WrgeDBx70KlLEXQw9Bb3brvVryHxGDYFC8qZfPNSwAUxUa0bJtVFzDOrT9p2jb81ag93FhFk9WBWP6TrSPFVyS57MgcIEivbC7p3/7hBZSt82nfOiPspQF+IFCyEmZbwA0R82gL623bzuwQJhZNiAh3DZA9rSeRP3poc4ObTcl7L1dsi+zwSMzPd1iR9GLKMvlqZrRth7lfsD6zCOdcvaMut5PHhDc6zvkbLdZyxK7uBZfqzS69+KBbbnPA9MsgBjHTCsRRaA37ghtqin+EQmmBY+ZmfwKOTCkt5XaWlewN8ByflAYg6fWH8qzftjnYgZM1bmGHjzAdhvRsDdFyoASwE/n/JSDB+LEd1DliwYKZUwy8re94P4GxVecmyWvIcdzScCqOMg2axJJP4mnrBevIDQzhiZC6BbP2EhhGAAXUPD20rzJ8uh0Tl7noW5du/lv1O4lGfNKyaCbfYsbwte7AQwe8R0slxKaLZAED9bdpSppV/Ae9NS3bkK4V0hySa0V4B9Zr2XuP7VXe2ORsx6Y4xCZ+EpfsKr9RuvMj9hkpMDsVn4zzVrCZ4ALcNq2tOGChh9lKd99cWd39/JZltBTQ0TjQzwor4UPAJ71yejvFP2KqKRi1PAKHP+ws5l3Au659BMnR8Zcc2NSllGgUM09iqTvCgOn2PTV33Yfe0fg+IrY2byrUh7LwBEuUKhHjcZZXL/RCQOLitoDgyB+Rsuv+hz5JqL4P0yvU2Fv1852MylKX2auPUVEjK7QVByTakRYcB/w6XFeMOu7pZZl8L1GGPVAWKTXzk8ihd+dc03lPB4wrHAJD7NDHH2pYpAsg7OBby16r77RVrQgSh2V5IMYtWAv1iePmRmqX3Wk/rX65pqFTeEODVLXE0VdfnQkTt2lwaagFK7TXsHhy9bAIIZqVf7GcIdkFG5m3z3sU9JPV6NThKYMg1KH32
 oRGHYJk4
 fuxFUdyra5JitNYZnJwsF+CxCAvK2u4oGDo5Hcewi4YMFovtbZVjVPLGl429xXlYycnphnDikisN4DXfRcS8GgCSsuFyDIezsi4pdLh/0FUIcf2OnD6qgmyLc1dhbjheIYAxDGAlHdw0rUwO+40orOx4SCfxVW0cX3ywtWtJJAAYWmW4dU4jay+k4Jq7staY+zQfTcP9Xm1TFIXS6HS0+llqCttcg8Xg1OV8vfq83Hn1sBPakHgL7Q/qHgKarYVjzdI84KrYoQGxzcsGWG36AsQlEM3Lvqp7s9kLU6TOdwke+1fhZxyLgn0e5kSwXp4U3JwoKIUHf/427pXpIIQY31eoUMdabyVBva0I80j4xLjh7Eycd4stMxG99NWmqducZWUUi0UQWcxrvoVZNageEd3z+51yuCVgtQ890aR67yrpL+v5ehdA1pbPuQSxPxl+w9zExKaZDWDbXPdjIYIZOGtjWYfH+/iULXpo2F89egKoVbhVXRDx+/vlGm2QEEY8NoC7tQuFG+sdJTn849Z/TwDJ1Hw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 10:15:21PM -0800, Zhengchuan Liang wrote:
> hugetlb_fault_mutex_hash() uses the address_space pointer and page index
> to select an entry in a global mutex table. An unprivileged user can
> create a no-reserve HugeTLB memfd with an empty huge page pool, build
> contention on one index, and time SIGBUS faults at chosen indices.
> Pointer-dependent mutex collisions expose equations that recover the
> exact address_space address.
> 
> Give each hugetlbfs inode a dedicated random hash seed instead, and hash
> the page index with that value. Operations on the same mapping continue
> to select the same mutex, while separate mappings retain independent
> bucket distributions without encoding an address. The seed is not
> relied upon as a secret and is not reused by another hash table.
> 
> Fixes: 8382d914ebf7 ("mm, hugetlb: improve page-fault scalability")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>

With the "const" fix, you can add:

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org



-- 
Oscar Salvador
SUSE Labs

