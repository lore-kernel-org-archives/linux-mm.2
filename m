Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90A42606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=QIRucv3J
Received: by kanga.kvack.org (Postfix)
	id 7B82D6B05B2; Wed,  2 Dec 2026 21:19:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7684D6B05B5; Wed,  2 Dec 2026 21:19:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6596C6B05B6; Wed,  2 Dec 2026 21:19:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 348D96B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:19:20 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A05288052C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:19:19 +0000 (UTC)
X-FDA: 85501064838.02.E02E0C5
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	by imf06.hostedemail.com (Postfix) with ESMTP id 47786180003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:19:17 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=QIRucv3J;
	dmarc=none;
	arc=pass ("zohomail.eu:s=zohoarc:i=1");
	spf=pass (imf06.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796264357;
	b=SB44K947zLAyq1ZnTxNE8b3HKQpetvTq5+7OyLVmcF/fLCXMQd1j5f0zX8s+XgLwayHzs/
	TANjuNOGa82RRTQCL8jPTAyhmssBuH7zHGGPbasPeIVoZgwyMCtQc37RhxpSNHIdTKyvEY
	kA0AjNmhtFuRtDyCiC1pHri2Hc8Y3vM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796264357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sv032rBcpQfRtNDAdgYh7e98yeXNXymFsY8Okrr3Kic=;
	b=a+50AZchakw6HBx3/iFGNMURz6hSDSRq//flGfDNslVu3V/tOXJiAf0iiW98uksunMRL3S
	kWVJZoG7SjBZBVkgRggcHE4A6AKkrWkQ7vTGPdlEDYi0i8BfDAIr2kzNo2D7fZbnYXXFKP
	rHaHZ3no/lIS6KjEqZeeeTz9MwBk2wg=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=QIRucv3J;
	dmarc=none;
	arc=pass ("zohomail.eu:s=zohoarc:i=1");
	spf=pass (imf06.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net
ARC-Seal: i=1; a=rsa-sha256; t=1796264348; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=HRkP69oSiZm96TeQKKpRHAzmv6eZDACNJCYie6LemYEQ7S109r0/TvpKA9ot1TWbhVBE152pX/iBTV3nVEqbiPebzFLlwwea9p2aVRGoHXOVePaMMcBiXWn6hSmtM5W50o0XmlgWzBiv88FIOaZAaYll4x4NHna1nOTKi4QE5GU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796264348; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=sv032rBcpQfRtNDAdgYh7e98yeXNXymFsY8Okrr3Kic=; 
	b=CJ+v2aRSTTXq4C2ahkvvR4l/zvGOL8n0xGKuJ/of852OX1TZyZCFaa0n8jgnNZZVZL+66WkPCETZ48tTz4vxAL8iDdAANvP+HXvn2rDqCc/4He6pMvj7xKp5l6+l88B62XDjFqMUe1PHKu5t7FBMUp/vLLRTvdOXJgIrChXowsQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=QIRucv3Jn7c44A2goUg1s3rVzoVbSsr/5tpWaFllKgzFb/W5PShDvBfwi9ZR1LJW6ZAu2i+hgiWRcOviv1wdfHtPfuG8vaJwPVWja5DkDFc4cMh6Y9/H7rZm/tglWqWGmsi7tD9nGAM9lBbrRjg2Twnyw+qPDm0YPOcYwsNP1NE=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=sv032rBcpQfRtNDAdgYh7e98yeXNXymFsY8Okrr3Kic=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796264348253560.0219917246263; Thu, 3 Dec 2026 03:19:08 +0100 (CET)
Date: Thu, 03 Dec 2026 03:19:08 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "huizhu" <hui.zhu@linux.dev>
Cc: "netfilter-devel" <netfilter-devel@vger.kernel.org>,
	"linux-mm" <linux-mm@kvack.org>,
	"Johannes Weiner" <hannes@cmpxchg.org>,
	"Michal Hocko" <mhocko@kernel.org>,
	"Roman Gushchin" <roman.gushchin@linux.dev>,
	"Shakeel Butt" <shakeel.butt@linux.dev>,
	"Muchun Song" <muchun.song@linux.dev>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"David Hildenbrand" <david@kernel.org>,
	"Pablo Neira Ayuso" <pablo@netfilter.org>,
	"Florian Westphal" <fw@strlen.de>, "Phil Sutter" <phil@nwl.cc>,
	"Shuah Khan" <shuah@kernel.org>, "Tejun Heo" <tj@kernel.org>,
	"Vladimir Davydov" <vdavydov.dev@gmail.com>,
	"Chris Down" <chris@chrisdown.name>,
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "cgroups" <cgroups@vger.kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kselftest" <linux-kselftest@vger.kernel.org>
Message-ID: <1a239b2ca50.36a66e22694686.5140051424523797730@asgari.net>
In-Reply-To: <20261115-b4-nfqueue-memory-accounting-v1-2-b9cc30819997@asgari.net>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-2-b9cc30819997@asgari.net>
Subject: Re: [PATCH RFC nf-next 2/9] memcg: bound memory.high delay
 arithmetic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-Stat-Signature: j6dkpfkgzonc7aigt3zy6ozugr8fni1t
X-Rspamd-Queue-Id: 47786180003
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796264357-795377
X-HE-Meta: U2FsdGVkX19VL3VGSfA6FXqWeRkBKz71ZK84YJ1jGUtm7r9Gjl2YjfUeJlDC4saGqcjJrCcQRWKcqSUcgnINwHw0O6n7Jb7nV26YoyjjiT9Qdg5DyxUYDNGHFqzz+ogHSD4qUSAuOjZi4kWMjncG4E691NH2CL8QSwYDykylu0DOKTA41pSaljdAjdq/0rvherBFUdWcOeMdV/LeKzWMUjC1sbx4TznrXFDEspWLV8d8OZnY5uoKT77slOxYT86BZ5vrBiVFWYozpFngzKaqHdX3jPSvV1UhyQPgGL3kUnNYHmqdWmfiWniBokE74/lbN2PlXlj5xxFF2TgvBhA5tUFs62l8iaOSB9khbLl5tyHrsM6U1Bz1tB5Ld/P9oTi26uG0e97Vfch6OzatPJcnamqqXisPi0mIFVVh8a8dd3PhtkZBtl5NVN6RjFizs5/msbsDiaA1ZMIim1VPPslphVhS4fpFknIDluFxgZc2y3l2U7rjqxusvUJvUMFtxN0DZt5sDPSjbDET/0rm8nreSpRQoXcj+uqylYGWMhXNV1rHvzLrTYhM9+etocUlpjiMc0sZMRYeCOpXfoxo17tsXwXj4TXxmBfcLx+pWeday6gXmW3uLPtD/+FZSBlNg6GMUrRJe5e8bQQu1vPNeq/INDGsCPkBYTxLqo6tlviNIXn6Wobw8NEQbqNlPprVOJtU3q/YUb0Hg6WQ9Fs15zvZ+0fH7g5WPEfZaZw/SWl7wL5wYiNSlvDDjPBwhY9YjUMJ1Etmn0U1VLZY6jOBYjYooYZKh+6Exdj5AYzIIZFEkZPLS+1JoNcYf1Tjewj/B5gTLWkObWS+uEcTls3hiA7UcP71FGGA+7W01XppGvggjUrbaoKGu6bI5q0qHPdoZE2GFrkiHrQcD9mmqFVs3yUvZQqvG64h1VegsPHKjT+wW1vNOLl2cPuprKAku0z6ZMjvFWEbWcC4L6QhTEemnOQ
 Y8bQYvA+
 jza5M7nyCjNxA9cpccJbkWq+zheZvFlxcs8fzhqAdHbVx84JNgdaJqHjHCsnHwSes4ePuiD+TtraRM5+JTBmVu+lVxmD+NCNCXn/aLfQsfTiYrhf4OVql7xK7+Gb9kKlDsvH15kkVSpF7WYDVTz342uMbp6pL3nJ25nDzUq9N3Z83ZUWXz8mm7kfKnmuNOt6kD4e76oWYSF7T4otZgc5KtcldrFuga9pzYzlcauCR9hkw4ReZFL0X4TUaqfaWjpw5o01I+fzWto2d/laCQzVL9WkWigBVaoYvDyQdfEBUB7Jm+wrbDWUdF007OTDQZpWvsY0sO3xBMz+1l6iYwHmK50sYDUZtxqBMWCxdKvLJqN1cy5mP9PJ3l/soZpO/mz0FwVj3R3s7/LqCV9MoLtHjV4/l+4DYAiuZM+1iP4NOZCoJNnKLrm72YY15YWi1CXWQWDBKkACjYwUL1A+liTfEYDxVEX8MyY02bOFMiG0qhFwdyWJ7/EndIIFEImU4ykuwLVADT2lvdt7/d5KJ9ss3yfSlPqVpasf7m6RubFXfYqMmqeRsu/hWQF0XI5yHp3hBsKt2f2klHAh1HU9aely3pOgeQSUg1PvyaehkcS8ljGVm+NCvjccZ8kvijy94jgLxPh+oxXIdhjZ/AuYkDB/KvNK1W81GiLE7fZNqIKdc1ojxlI1CHRYV3+6grcmBOSDbjjJs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hui and Zhang Jiao,

I saw your discussion about combining the memory.high fixes here:
https://lists.openwall.net/linux-kernel/2026/11/18/558

I worked on the same delay calculation in my NFQUEUE RFC. One case
that might be useful for your combined fix is a task with one page of
deferred debt when usage is three times memory.high. At HZ=250 the
expected delay after the final clamp is 500 jiffies (two seconds).

The case is in memcg_high_test_delay() in patch 3 of my RFC.
https://lore.kernel.org/all/20261115-b4-nfqueue-memory-accounting-v1-3-b9cc30819997@asgari.net/

Would it be useful if I adapted that test for your series?

Thanks,
Alireza


