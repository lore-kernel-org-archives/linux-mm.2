Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5814E606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ5wTr/4
Received: by kanga.kvack.org (Postfix)
	id 7DCD96B00EF; Wed, 16 Dec 2026 10:14:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78CE26B05B4; Wed, 16 Dec 2026 10:14:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CA066B05BA; Wed, 16 Dec 2026 10:14:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4DA356B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:14:36 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DCA261209F7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:14:35 +0000 (UTC)
X-FDA: 85550192910.29.8BFEFC4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 42B8A1A0014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:14:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aJ5wTr/4";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797434074;
	b=ETuxcSFg5CPLWoUL6XwctpLSE8KtqWBmkPdm7WKhDJDt66jEKHjaMLHVJQaufItjv76XZA
	m5AJtOoFRjBnzXbYdIdDIJKDCsWlmrckkO0NbK1nThBqnrkANGwihuOm4iN+THTY2Y/PKQ
	OOoTuIVMxVHaVJJaOM8x3EiSZVkYjHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797434074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I9sbn8OHTjzft4xqgg4gS2/YudGoAj5rBra0Nnpcyoo=;
	b=gRcla5L4dD1cbt1xC2UHO29Ck3koqEGsqvH6Pb0S8NTbsst8IwJrpBcI9GLeVXoWi9KvuP
	Jkiu5ruoxnHGjYsaRtWPMYZNkTlGP+MTJSS+IMI6qv0GVVFE/xvor6xLMlnn72I8SmZgWu
	kr+V+kNLbaAYG3P8juC/PzY2JF701kU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aJ5wTr/4";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2A41043B38;
	Wed, 16 Dec 2026 15:14:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19EC41F01565;
	Wed, 16 Dec 2026 15:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434073;
	bh=I9sbn8OHTjzft4xqgg4gS2/YudGoAj5rBra0Nnpcyoo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aJ5wTr/46j15kKJnUI4gGIgNuAtNxRaj/jj5Cq5vVPryT81E18DdYClBeYocuoiPR
	 12a8tFdp7nDBwsGvEXCe74iWJlzUAlnU60uW+lQSuUMM59I6KvxAs7YJ6Ef+KYXRnO
	 ZbTc8iAH9vb78THBGN56FejV2ak6IhJ6g8aWwdVgFz0sKunFcIaVD09zNY5LgSqLQa
	 EF0s1QHH39rExw7r1K5I7zYhkHOT0CK4sqayonS7iMgdHNf5zk2vfaWa2QQMyNK9LD
	 xC45+zBt0eSrZpnHOnFVUTruslZr17eSMwWh0Om4qx3Z+vDO86n3NxvZoli+m72xbD
	 Ar8cS8WhWYSRQ==
Date: Wed, 16 Dec 2026 15:14:26 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
Message-ID: <ayKqwb6grRyYb9O2@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin>
 <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 42B8A1A0014
X-Stat-Signature: ndspun9y764opx3w5ek54ak35d4ykywy
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797434074-632824
X-HE-Meta: U2FsdGVkX1/i+/uwx1EEP9tsJgNVdlNAPmn7ag2AYw83OUuHzKilwTugzDrBLlGAtVZjo6lIrT5TQdRZGOhuBt0ywkTKyJY11t5SbmJTsev6+gXO+QdqXYI+/SpNcQsFZ1oQYNwoddrt0c02euzb7FMQCw6PztYj2XdPrtpioYMYMas6bPgwrVyaN6jwdLANHDyLnX3BCkFk7wLZhizEfelzfnl3WRdLTgjwynekiS9inGiKINvxrVSpTIVxta2c9Ix/Q/1wBdpWemVVKUnjviiC+FSPkwGBaCcHxLRt98O2Z31+k2ffM/oU2UxbC8tlteGNdyUTsO7K16alGkHNi6QYQh6BRYSwUUot2k4P5dxtTZYvB+0G2N14aHv2Sd0bYi4cW6aEXfdeDNFKWbKkmSEn7rEB7ibZ6wIxREa14OJIRXu8KsVuWWuzjKujNwUIJNqnzp34kqUpzwplOmT5ZENf+qCq5KtGUUggFwQIGW8mtxhsTZdPpit2N5QzQzP/WXsUmPEoBZRuxR8hCo9Y1bDSNs+dMhcUYQHZW090s3pGvd9Lhbby6ca2B4L5tGtfzQPKSWBtalbqyzurpohprNVipJVQXIjNpAzVYlUxw4YLmk5VZr0a11JiPgCDw/QOcFR+80YhTro0XQQ9FFiKurcrveTWOvhAxye4/dgsRS/oxX1O/6jMrCPpTweKguP097OsN6FVg1fwUVhn4GFPKky0ua/1TlQXOimv8RsLh3fhU6gk5CQBTSS1RJt3Go5dykJ2KnqVYwLyeIjf+igBTsLsmOPndxRX2E0SMtgEkOjyk4NEWz/Wy1dvM3cdyKCzAvIRpwRz97/RhS9hTZXLJdJYW+0yn3WxXZUdgGGDGl3Bwev1tNYHiyGK9R9ssOmDqALTzEetJoSJfCLetrJt5NUfk7RgYKKoIEi4j7kVIn4hXi42KxMC8v73ueEgD0iMgs6vl9cLNX1j0e2DsNh
 4d+ApIkZ
 okWCb/GBPgZHZLJAaFQW+LvTy1VYrC7QBhJZgi1HdbOkou8wz0oOeU/DdFMA2DY7O/UjEm2d8JTMrcLyQMGCrsgQB2l+Bw9Oz9KEqz0U27DhnzauNJoqM7udEkF10IA8pSsA27iPohZYl7bI5yvKBNX9eNpDjE/SUZDD+tK9MMPcukh4byZbSu7dKL8+TohrCrQEqTAs5REDQaCHRaPJ/0dEmqjFMqmVmH5heI+IclZy2WT9A0WO+UELiK9eVt44SX3e9EWBXSMgksTgdT5OEHjKYH1cCJ/ZLkgnfRMyflVJYHpGGcAyJ8IBE8FIYKlf/N294IXArhOqChN+GvcycNzsGcMAmgOP6r00bXF+g6IPWo+nalYV8l/1qOuwUxihqtJ9t/ENMxFRy1m0osiHrp9axHLCxSUC1my+UUK9MPXhw4qYZoB7YvE0qE5LLjrN3LprCPVdDHc8rHNOgDcW/XvYvpLAA5XSxoufw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:53:39PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 12:22, Lorenzo Stoakes (ARM) wrote:
> > Ack, though fixes sent this week would ideally go in the PR for 7.5, OTOH if we
> > want some more time in -next, can send as hotfixes in 7.5-rc1!
>
> No need to rush, this all has time for 7.5-rc1.

Ack, no problem!

--
Cheers, Lorenzo

