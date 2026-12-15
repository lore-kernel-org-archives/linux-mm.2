Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5F41606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d21xy2Km
Received: by kanga.kvack.org (Postfix)
	id 6F4606B05B3; Tue, 15 Dec 2026 14:36:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A5436B05B4; Tue, 15 Dec 2026 14:36:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BA4D6B05B6; Tue, 15 Dec 2026 14:36:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 36DC46B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:36:37 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C4F4B40525
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:36:36 +0000 (UTC)
X-FDA: 85547224392.30.DFE9360
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 357E316000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:36:35 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d21xy2Km;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797363395;
	b=Ixgs5yZDRchiZn5WLtaVazX5AYdCFJBp0EPH2zAttZOghEvFdD5cQXncQ2majyHgviMivT
	qZA/dLn+hce8uyalfpV6OEBcKHRxPlXugTPY14hmS+ceKdgy2vEqdCcYPrUOy72mmDpWHH
	J/USkUMtvs2u64O8ZCYRGTfqOq8Gvew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797363395;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Su/h34yPyuvtmCztLXaRCDwtTj5AvPCt3oK+kcDrD0k=;
	b=fCjtbomoTbUIx19YlqLGaWtLWgyU4aNzZkJVzmNkIKsELfEj9NkqhnK3ceAPjAk27iXpSA
	Q9vxwJkOefhDzkS8t4tURzpc4XuO1eSEQ44EiAvho+nVDrx8fwkkBpBSBQjAujoZJNNxpX
	byV9mEzT9HsjzxQZzAXsdXbL295dZZs=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d21xy2Km;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 558D741B06;
	Tue, 15 Dec 2026 19:36:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3781F00936;
	Tue, 15 Dec 2026 19:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363394;
	bh=Su/h34yPyuvtmCztLXaRCDwtTj5AvPCt3oK+kcDrD0k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d21xy2KmZ5EH+DLM0P1MB4+6PhBTlmhgxdc/sdmno1//0ozK4HER1pIDUGQQPF80n
	 f4hXKLxTDZ4ZlBgAApgek5LXxw8nDdoa19Q10snXYFbqLpbkCuMluZ+wAmYWUjiJrC
	 w2MVpP87I82ICPMaYFmCCmA4/L4RxAgvL5XlOJEgCmzbv8/1ni67cuBkUldfTDqo8O
	 FeI3MpUzNJrDD8iMyyYkuBerZz3RN+sJ1U4hTjkA3NPf3rpFe1XDHa44XB/vKis2fZ
	 76l5Lm7vUd3NoyLkDnkG0mo0UaFpdMico+YwGtcK0m2ima1YYkzzxzdnFcUk7IA3aB
	 7V4kK3E7/Pk9w==
Date: Tue, 15 Dec 2026 09:36:33 -1000
Message-ID: <c6ccfcb7f336f17a9567258b36df57f1@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jin Huang <studyjinhuang@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 357E316000A
X-Stat-Signature: bma15q41ydry3uoywi3ezj6x66km78qy
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797363395-114711
X-HE-Meta: U2FsdGVkX18Ugs2+J1Hfr08Fj0euiw+yMiuflE+2XRHy7r8T9Qb6tSgfrlRJRgpGwhivluzvINsY+lamOFEN/N/mxPTsIJd5dxgbD14MN8qD3UMoN4Ca/8QdvasYWNS8QPgEedKsMMjt6SO68VmqhXyneMqniyO2OHxZCIXeSuraeVXmOJC2TSFsOA0mMZyrzEmkfRR7JJy6KHdJeqoDJ5ilzQWcz6lOXuND8HU87CiOlFIRYzf/Mwu6LzHtYqI8uufjGSJ0/WL0FCufakBx9xbFGZIajOBLLLDrGlbhQJHs3C31ANLOSvF/K1UQjvakzeNLoSuSzh3DmxCKmsDueRe1WtGegva2lBSWDYWfPGbpj1kL1HGZmx7HSw+LAZJ3oSxWq7IpH8XL8DhfUHCEZO9DaQHewrJ2ZA+GQqCcWvJBSSdAvefZ9G+8O/56fl+V7hlXQC7VrIqIoK1Fqe7cJdvF9R1zzQEBv5RXdtVLCK4iQ3r7zpVKUFdcQTNXKJXJJ2mTSeVjLEhlVlTs4lID2PRZeSFUXCkekCW1mlJxC5RRiThMx4t///Fe6IoOTCu11bV6Su6kZQi9zyhIdssi/1tu3L4WS/5g+ftgikikzZi0ngdWgnwiOX27b3DmVUu1+WEjpcDXdPkcU87vAqvEvslCR+nCAtmGB3Aa7hJV5kYDCG8t54V/ovCI0wu3T7fO/3Qo2Gb+P4Rj6WSKlWdhZMz3NYx8Nt/8qNS5kDcuA8okKsfSqUfcbaVrWEl9WYZl9UN1tlMmObj+yTuSDTHeB1xwOYqqx0rxGptE08gLDWhFUyQKLxujlkyQBTtV4fhYLQGNfq8bHlJfdlXbqm8rY9piV6vRzCJ/LB5l9skV0RvHkoFNq74vQTZP/IqKPCTQ1/hsQDZqZuUmN1XVoaBrSjCjBsqL8bEXkgtHGILU483mDQaaq3xFbWBwUQYBceVjGn0vh/+K3R4cwB1fL0W
 QrC3WEuI
 JfdDmHND1WYAsjylRg3docRStAz4XXm0NkwAZLsCHdas+YlCMaFDqe3Jef82SVFIcXHupoPvFys+YyCb9NfCXM235/Pf851O5OGCt7ERAdQrvZZ5LZdLN6e3zX8/YAu+oURjH/TMdi7g//ju4w6NqUXB9ybgFbzgd1CQl/Jh31zxCGHoYydiEtsyffd7pTXJ529t0YOfxFkKyy42Qxyyi584uy7XvDxrijBtOBJkoU9t3hfZ3ME+17TaFZOtzI9KYKhhQ8om7w5Zmt5s8VLpY8u1OBgE1IQHFAxpexklm0ZMNKBENQYkx9a2gbgXzJoAfDnMLlUk7gZs5RRzqcnGovyootJ4aS/UAOi9z0JBxyCoXXjYOAb6OseHXyzqUnDeHGb89DYHb2I1tEbIXSrLqJVYonc0NFGl5UUO/He5szuFzvSsf15FSiGKaf+JdNbfMKFTaM0P79/7iL0Kq9iD+AWS4fn3C4ITALtlI3HLA+Zi/7+/TmcUcXaTsUJqV0731sq+84exQ1IA8uhI1YltlDI+4YLjFj333TRwsfyUHj66g0ESrzO2qfs6o8TvMqUGLbuJm24JT1jyZgAF/BxzXQwJaapwnBScEu0xBkGC/RaeZTC2BKu5xERl+lDjfN4KsOe6Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 06:01:25PM -0700, Jin Huang wrote:
> test_memcg_sock() creates a pipe for each tcp_server child it starts,
> through which the child reports whether it could set up its listening
> socket. Two error paths jump to cleanup without closing that pipe:
>
> - if cg_run_nowait() fails, both ends of the pipe are leaked;
> - if the report cannot be read, e.g. because the child exited or was
>   killed before writing it, the read end is leaked.
>
> The leaked fds stay open until test_memcontrol exits.
>
> Close the remaining pipe ends on both error paths.
>
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>

Andrew, as we recently had a conflict in this file between -mm and
cgroup, do you want to take this one? It applies cleanly on mm-stable.

Thanks.

--
tejun

