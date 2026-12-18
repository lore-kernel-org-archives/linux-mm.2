Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6779E606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 06:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qs5ZCz6h
Received: by kanga.kvack.org (Postfix)
	id DC5986B05CF; Fri, 18 Dec 2026 01:41:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6ED26B05D2; Fri, 18 Dec 2026 01:41:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C849A6B05D6; Fri, 18 Dec 2026 01:41:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9BD326B05CF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:41:43 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7DF661A0651
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:43 +0000 (UTC)
X-FDA: 85556158086.30.F594B26
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf12.hostedemail.com (Postfix) with ESMTP id AC6FD4000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:41 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Qs5ZCz6h;
	spf=pass (imf12.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797576101;
	b=yW2QmgbNMdQddcP7A9cmOsqLALQJo0DrE7DIQXSNbVTnYo2Fk0QxevBPO3Gqa/oK/sCtW7
	v2NrA2UM5m2ZAY9/URj7ecq9SPcDPyEylkJ8eiRg/KJt6pnJ/1RWKOVhufuBCztTBt5a5T
	Jc07IafkhZTFU+sng8DIa9FEP1CRwVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797576101;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J4kCS6PUTKT6xfEYQcSCMjuaLif506B6d+IyEDf1b44=;
	b=RQ0yGxIBo3UyVM3+yGE0U+hI8cA/6WnB9oYjQrzMp336EvN3gaTdwUKd49NfydV6tQ/9AZ
	JnjeyVXRX4Qibn6M2DvArG7Orz0vq1wwQS86giIvQIsey2k1d60lbR+lrXy9nVwaJlI8ip
	RHTvmnuB8bh7XBL27inXKuBDRr64Slo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Qs5ZCz6h;
	spf=pass (imf12.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b7aeda37d0so6468567b3.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576101; x=1798180901; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4kCS6PUTKT6xfEYQcSCMjuaLif506B6d+IyEDf1b44=;
        b=Qs5ZCz6h5llsEfQbMYbDHMRO7unqnYnroZaeV1Phr+cOAnEjg3mwbtewuXPBNesK94
         NdXlIwBmJYaxMH1MlIjXPnSnX1a1Sp+1UmeqXXLSTWlMlxRxBkWVl2yEw0DjVXnKoLa7
         ftx+HBgZvrGwnDdAub5Y+1k22m2zQItnBnNnSUyLGDFp8UEgrkU7xieQYUI8InzsU7vh
         9Ly2GGvc5lTw50RCCgm9oVqrnuCDC75OzNxN6ESXvCVrRa1JuqklqeRTHpqmu57phlWc
         LJw08czzK0XN/k2FilMrLns9aRltgw2/GUZFX4wKf991w+lwRu9GTHi2ilzJIVwOuMS5
         hgxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576101; x=1798180901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4kCS6PUTKT6xfEYQcSCMjuaLif506B6d+IyEDf1b44=;
        b=wpDW127AtmCfdl2y8RHuNMTOr8acTlCJwLvJ2zsY/w5fAEkljnRZPujXkmY8cKyjPh
         IeZXVVsnk/2NqVGP30E6ye63ryIxD+dZPSRRVLYd8vn5A2xUWiIzKXZl4qqDlfPkr6eB
         uKudDSmq3bB+44MiVAHVgsZpL+aiVDpmNprlpYJSQvVCY9oA+Q9gxu1w1/SrfUHBI8EL
         3fJkGMRSk7TuflF9ZRLJ/YjYwhCrb7X6VakTQ9ncQZPAdcfK4255v+jU9AWaNsXHpBom
         b1sKlFGCQDJ262pCo5rAW8rNEfjhGrOpbNgKHg96JHrBfqM9mhea/DiHm5pw6wRrlabu
         jhqA==
X-Forwarded-Encrypted: i=1; AL+hErECZDJPJPBHIY3DEA4KRa+64TeSNWfpSolHi51ZFXulLgdMLu0PXh3ItEIpLkC/inJ3vOYpdgmRBQ==@kvack.org
X-Gm-Message-State: AB4q+uHEp5uM3oajPnYb2SA10YfmNNPAMQzoiKLKorV5NOjhLG4jkCgB
	tkRIbJUbXTlgjlQYrWuuSJJ7plup2PgxW9hJEdi/GJJWfDqpwO4q6pI=
X-Gm-Gg: AZFdTZeQCjyQ8KyT4qXhoWDInwEqUjnBzC+zYpswb628iQEUfLEdcbj99wB5YWFPkMa
	PvRx133N4TzZdui1cQZCGqtEpBK2eWQ7uy+lhOuID+UAFBvzhCQ5NSKWUnlngbJpG953fCHUbwM
	Ev92fzWK7wyEXQtxMaWzAZo9BSgOcR1cf+p11K+Zx+gnvjl1dwM2fHFvMfLe4YcL3VJxHhPMYcV
	gTGpaFbAnswT/YYy7F5Ob907hG0bJ53j6Q8zbyMtbYwhDWu5SNsQwEmuELoNFi5V0szfOVEi1ZT
	o9JVJDpIuGisMOlfQxyYSgeiGD6plnHh+NxbQry45sVbvwun3+ehIb7DnM73pfiDKwYW2oIIauv
	oLh+Izomi9+Zcdi5SkT1Xt4AOUpoVhBGF+WwOQGsYiSf6PCGEv3e/A0Qeu9kfN3uf9Toy6Fee0+
	svADM+sYXSJljjbI3CTXJbXRS0B7GcVvJkHM9mHCv6DBmlzcljjaTdvULMoL2T2mO+UK8SY9dGA
	k0Z2/YXTtdAaLKpvISkQjUL2se8pqWWOlu1pvMIBxTGKTIX/igTmWbyy3meXSRIx9qxk90GsIlQ
	Qn1aMqeAEUp+L43Z5VhhJlv+1TXat6D7i7MyhmdDSZcgznL2Xn5O8qB4PeEjHQ1pVvsJgs/bbgj
	0Z4G25YdAiFfXzyCF2mglZdEcV15hErvRX4x1qig=
X-Received: by 2002:a05:690c:388:b0:8b4:e2dc:3f2e with SMTP id 00721157ae682-8b7d88cdfa1mr21995697b3.8.1797576100850;
        Thu, 17 Dec 2026 22:41:40 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7c7b3dd97sm30364727b3.37.2026.12.17.22.41.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:40 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Date: Thu, 17 Dec 2026 22:41:37 -0800
Message-ID: <20261218064137.52665-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218021620.182725-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-3-ravis.opensrc@gmail.com> <20261218021620.182725-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AC6FD4000A
X-Rspam-User:
X-Stat-Signature: 3pcrfys8gdxza5u69qhggaqrzgqkubga
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797576101-502045
X-HE-Meta: U2FsdGVkX1/ShrMeh3/ckAuSxGff650wGPuIB0JmWfpnx7tIQ9JhelCpgxx3GqS5RyY8n92eQNRhjTKdz+hRTRwTlkwwjEZeZ9qWDVZgemt8v8n2+F7OGcn3nOZZYVtQqwt//ewUNl1Z4ISuaGNwQkl2+sIBeSzEEBfFHUqgTX8lFUbCczAs/FiKazB1Zye0jds+mWUTe+nh7d7H+MeFToQh5XrXqAmfoEGVHYjHG9jPYrQ2Fj58v9FJK+5kvdkKe79fLhxOh4MHCkwSemrVK6vaxmNKJEybFto2ZgzaH8Y4sSBedp199ZHm+DKyuqY8f7u/qcfZ+NRrk4vYJMCYeWw64jZBnxu8C7bGRUetBbfyMcMJo6seeBfuFp9fRQNsXYAL/UsAvh4uX+yz5Z7P9UpsSTkRyOCHcfqZbzgd8wbJCXQHmSZd0zjJvrNNi9h9/okRP6ZR4Mhzsvu+fJzNRCGw311D1BB4RgPP4xGaYmnXWF7upDnROBEZkZcJ+0aOdSta0fMYiMZF1vo0ofb0+49n/jhmwx9VcbMf/aBNiUyrJ3fHOGPWDB6vmvqCvWw0n8v3QgKuMj+zvHESt0aYPMTHn7ojzFSLabh3nFw2vRp/9R3IIYKYjOnNNsfENzBD8VN+jKWgg3wZdsdtoOaMC1vSI0NoK8IgMCPf9HZoKy3zztqPyilbDwl0TOfwpqv0cmkm1+vdlz12DEGbffyEiDRYwR4SSbWSvxlmeXlCdQW03WXRmBo0n0RJUYVn87+oUIHIpSnGE3GfNGc+qDP86U31c1Jy6CAh9G86KbsWwQIDNw9TOfZyfq0n90vbzH9mXx9zn6Yzc8dHwgU71779x3MvFuR0ske23SiChV5igaHXQXPE+C02F90VGcHZLICO+Z640VOZMOhsA7YkIMF6zFBXdYiL8PRM6f5oS5xbmH7piOTGDFFEvHhT6enMUkd7fnNToa/Fr9lEO/GSDMr
 OHpX3i3A
 aM+XYUbwRWXWH8FcXhN2fStUB6wpOXDGmXNsYMYhcRUq06rL6a0mYx3F53JpbuTPRDBwsGZmdKILAuiPVTPzGlZubY8cfd1Jb61XomSiUdvY2EgFnXHsRa2jfIAxauubxHpbBfEeHJ5N+IOC5wo2o8Zx74aCV3YAmhMQUs6BdIB4X1snBT1i0Y7+PKg5tGVSOoiePbILfBU5HYj93AXkxqRR14FR6nRCWoeB4DICTHuqEKBL3Zqh4bPfKaiTfGawXeHgUihSc76K5qBVcjgEye8MVXRiMkzveyPJp2OaOY1jFXWX7VrwSSCqb7eGNjNY2Wk5s9poqf+YndPCoezDyA5uM4os6B+c9I/YU82845g1/xcjPOah2yDDUTugw80PX3/fGPOTcCq/5Pul0JYsTQJJjV7gE7JFWYDdLU/DeSRmSfCXY8Chlh1jf24qNUCDwtPQn6Y4mEYONZxZ/BpFnZi78QDd2FtL1JJlRNBytP47+aOKt35YM2B8+OjEs+/16NjMl0wB8OEilzTokQGlrRlK71sX7+fY/aruRg0QqR+QTXyBSmxWqjgqngHMGvKx+nJsg+Ril0yR6MkwLLWtEM9KrqQGSPrITBA7XRA36yTwtCxfsKesyGU0IWrl03fBvyU2EqbY+bQhER9Fvr8T4VBDsZqQAqlAA1lfU5ckUXpjmNZkiwarLqyVPJnpJqIHk7QDDgZ67vMhGTn4DdBZaO8kn3GwCKnVHwMTbK3lE6Jzd5NKvt7mLF7Yf2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The intention was defensive, to avoid accepting a report with an
empty or inverted range that does not describe a meaningful
interval, yet still consumes queue capacity, can match lookups it
should not, and may overwrite a valid report, with no indication
to the submitter.

I agree sane producers will not submit such ranges, and validating
their inputs is the producer's responsibility rather than something
the queue needs to enforce as ABI. I will drop this patch in v2.

Thanks,
Ravi

