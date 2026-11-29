Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51A7F606A32E
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPRyviMB
Received: by kanga.kvack.org (Postfix)
	id 686F66B05B3; Sun, 29 Nov 2026 05:24:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65E306B05BD; Sun, 29 Nov 2026 05:24:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5736C6B05BE; Sun, 29 Nov 2026 05:24:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 271A76B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:24:42 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 99E218014A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:24:41 +0000 (UTC)
X-FDA: 85487772762.17.B5C6DC3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id DFA4A40004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:24:39 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DPRyviMB;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947880;
	b=yq/B3qfRIH4POPB+F20gptTf7MUPhZOGe8beCMoHLfur6byFBdSwUPHJleAuIwY4P+vNWV
	teO3+k+jtTz4zR3yaBC8xwtQa/X4E4ddEposhis2wv/bwrqjN/8l+v7gijmqepH4yDyulq
	XQMdsVRbvDLmrqcTsWX3RUlIxZ8tvoo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947880;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WhDUMKrR8IXxWnhe4ffzVWYiWh5A0hl1IhKyiDij+WM=;
	b=u8IAmmnJE4Et27xUJ6dg0Ra2EvVlTVa1vv7mJtpoMLrArgyN3cpWogZZOWvwL9a1MD1obh
	wFQo3FJgctcwK+nHLHSc7GBjjCMT7GQDPIOHAYo2PHFIWB/hly1Tj6kQvWSYLoGsVbL1GY
	JOmDFJSnmMOlqPvjy/vltC1cMdE48OY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DPRyviMB;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D37F602D3;
	Sun, 29 Nov 2026 10:24:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F711F00896;
	Sun, 29 Nov 2026 10:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947878;
	bh=WhDUMKrR8IXxWnhe4ffzVWYiWh5A0hl1IhKyiDij+WM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DPRyviMB1TGcdXUd4LZnucAuhJeEhFBzSIZBTy2PU13Nn6dXfzKJjoF9oJRPkFvqC
	 g9JDMvVdJq0dMibfzbW0o+M/vZJy4BpYJ6m7AlCDMD/APijS586MHzfedwsEziSzS6
	 CvAn7/RZjGYkCM9wZgWPuqeqKXDl1VJEkYj4oMwdbKGj1aOli64pBOisaCeMOFZwk9
	 o/oXjfeJ+bcAqwNGRjxWPPmpbYhea4Ohzu3ygN9xOqSxAh3Rmm1DzYMyA2ykEppKhq
	 gUlKdUMxnh45iPA3rnMc74XBU1ymNgSBL+7u/4Xv8PhVB4rsmub2rSOfSvMyf09F5N
	 g0KQi3ps0rVeQ==
Message-ID: <b176b03a-db74-482a-9e23-03354d5a6338@kernel.org>
Date: Sun, 29 Nov 2026 11:24:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 3/4] net: skbuff: limit folio refcount when
 splicing pages into skbs
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, sdf.kernel@gmail.com, willemb@google.com,
 horms@kernel.org, akpm@linux-foundation.org, kas@kernel.org,
 songliubraving@fb.com, hannes@cmpxchg.org, riel@surriel.com,
 willy@infradead.org, ncardwell@google.com, kuniyu@google.com,
 pfalcato@suse.de, cel@kernel.org, jlayton@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 stable@vger.kernel.org
References: <20261126-skb_refcount_overflow-v2-3-a6f600a5634a@kernel.org>
 <179581451032.3135.17667643003292457918@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179581451032.3135.17667643003292457918@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: DFA4A40004
X-Stat-Signature: ty9m9eaky1b3gr971e1niypouchc7efj
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795947879-623863
X-HE-Meta: U2FsdGVkX19SIPr1UvVBkcKPtLd0sMc8gFsGwiYUGIJ7HikBD/JIYY8nm7Wx5DgSjo8BOP/WcGaIpdK7bDglGr3obMXOow3AzIJQDKqdu9s2CLSj/lzzUgxZLDrh/vmtkUSfPgBULUamDdw1gyCJFkDi6ge37SFLzIz9Zcn8gV7AoIqx4yhxucRI0Bx0EhGfuDMdk6JP3zCfEFSI8VKWgxpLOVPwGtB/nKOF0TelNwvbzreKdzpxoDpY4QYPjWune7j4tEPgHj4k2iWEjVP9NwuuRWNUGQ6UJPswlpEPS/h5jJF7OMRA3jhBW+M27FNMOVLKBvgUG70nNddhTdVYA6tm3aQYjNkbwJU/YVtlu4OP2AnfTe8GVxQi5Q3/hXqJ0O244/Hui2VyJmEeZlox8FQvK8Shm9bQ3OAYU7OmOWOSpL5e9BFrX5IQDxLfEAHCwMpBX85LOCIlw42usLjyiePuXRusF3mKyRqhhRVhYva05wpGE0tScN0Webrkl5vJsAYEuRLYe2o9+Q/zMfFyDsD2iISdttb3sxV6hLvuNmEi/B7Ryh+erWltJLGI12bDH1ziV9IsQcKw+3n8D85ucb6IqRTobyMpn/mKiwMlu51oyQ8lunXmyDzT+M8+SPRvgzvEDKN7xkiQAsBenBgxGhcicRvKrJbbp5GMroirSDTXqUTZt0bdZgcts4R4+Mvi+9MIJYwutIPgwNrYFwn513iakEWoUuen6DBuEKmv4j83TZ+stPUdPr7ZafwfyYWPdM7Vp2iE1JMjYquG/Ny+prkaNftiEoSUlpX7NcIlPzvjCk3Gq78U226QoiLcntVaDw7b7DKQuZ/pMFpz35XezlhrLKFyT6U5FHffaWFlqAD9GZ2fxtfJNp4HBpqLp1FsRaKtsq4jDVgzV8XoHNy+Y3ttaj+lnhtjOJBLZljHNYAdVIA7GP+B8EvYjPE7DIFkYoZv2AkI4Wkdi6JEqzW
 uM9mUmPP
 VlEVsGTBiODQg1baWP6IYORu1oth6Cd7heodv6jA+0BiJt4WZCu//HtwVjGdH6QARzi74wAhrjQdm3vYD8QvYVRXtA2vdG84Z8PHbmzVYD3dDWsBE/iAcJi+d6J0dEx+VL51275q3unewGA4fZo89O3YajutybO8Ec9Efs8Iz3td/ipZsTb/VDUEr653RNU85PYmS0eF8bW8ELbwmfdojtKE8FtDR/u1a9cXEXiQwC7zG6Fi3lpWv0m9PawsHRtcar9jN/2QTHmTSsZjIIIAoR6Jb3+wk96w0o4dR1yYt9J6iN2ZZNOZRZhhNfut6z+/NxjEHOHhdeglXxVd+YnuJ4JpxdJbPo19x056UE8IVYXN4zDfsDGCyWNDMLlv6HzGFXhDkSxdF0xhtMBpVDKQXxpNW+BkAuGIUxHZSvhA7J7rG3VQ1jgJsvTrrE0bDIZssBijOEHwdISiuCWnsbZz9SLn/QhiNhqY50NNFNfpKe0ARSdBMcMbP+v7eYzdVvBoFJ6bOSrW7nhgZEkE7e4hFu48t7bsSBupjJJVkyxt2pM/lkulYraxiicu+89RQMFlABxiQuB5Lue6z+tP5+uTcGlN3heJjYZarqw1a03aIkknVNjm4bmPrHUWSzMNLBtnloXwDGwJWAoviuWY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 22:21, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The refcount-limit fix does not cover kernel TLS, so the case
>   the commit message uses as its example (sunrpc/nfsd sending pagecache…

I think this was answered before and I extended the cover letter.

-- 
Cheers,

David

