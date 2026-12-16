Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 690A3606F4F2
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmwDT09M
Received: by kanga.kvack.org (Postfix)
	id 8D08C6B05B3; Wed, 16 Dec 2026 16:02:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 880FF6B05B4; Wed, 16 Dec 2026 16:02:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76FF96B05B5; Wed, 16 Dec 2026 16:02:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 545606B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:02:52 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4990640ED2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:02:50 +0000 (UTC)
X-FDA: 85551070500.12.8F10CF0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 986248001B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:02:46 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HmwDT09M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797454966;
	b=RUQAYUdcx48qSdlav2NlmNXws1AmSHiEv9oNu4/JVavg+kO0TT/o/iuZ/AuHe4sLVi+JS5
	Ay+ApBhpsvd7QWLzUNyf5EiZJIFW4qYVaFmf/kTi3eBW3Q3Y55WqxV9BlItTDy3BwUdKIm
	1sLdpgiJdC9LDFAKiuZslq78flpx+bY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797454966;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G8xCkPBVPNxHJmksgbRkaSR/RCXZEjI3CkYmBs6KbQ8=;
	b=aLR/WDyTn37gRzybfyNxDxgTeA/5fTJmDJPvK6+van2Q/z/z8j6ULW511J0l5RaJ7vAtk5
	32QvUpMlQH8ODZdE4wqxd4aXVDrYeO/b1iutO9WlHhhOBM9nL+sns4q3G4xILc+6cPvH+/
	ybQFbaU1v8nukZVqrcfKRCMjd20Xr4Y=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HmwDT09M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 19FB462062
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:02:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FFB81F01565;
	Wed, 16 Dec 2026 21:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454965;
	bh=G8xCkPBVPNxHJmksgbRkaSR/RCXZEjI3CkYmBs6KbQ8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=HmwDT09MYk9XEx5liT6zLSCAMT4WeAIIKIiwywldV3o8rnLw5sbH7dJ57WqasFZDh
	 gkoFlk15ePj70mpxF1nnX4Zaz8VcbKMBKDZ4WnXvpE5mPb5QWXiZQ6b/w+otMVWIe4
	 rKN1PgtaYhWb/t0NASNvvFE4VUSUezyRpc9n+F5h7lwBzpmuOLkPM5uykTanKKkhab
	 5DVGJQR41CUXd0K2ICblPVeoBsaTu708P7UpSs1X3pAyIvd/ZDm3qWD4aNB9uuFX2R
	 WbevR8jDN9Z1GQCSuzuJLYdLYdmDrMelqIacRD16yvJZt9B+F7ZrlA37flwrjrROOH
	 vC1MnWIzNI4xA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 17883780043;
	Wed, 16 Dec 2026 16:02:45 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 16:02:45 -0500
X-ME-Sender: <xms:dPwiazh22TEPPSkpMUjMHsP3aOwwTWoTVnu-_BTVdsaStQrUSj9xkg>
    <xme:dPwia615_ABFcX0igeoQ90ho6mEWKusuftY0fFvI_1osMV-8YV_5zlbl2jbTy8aVa
    cNWtM7jC-dEgt-e-gXuv7IUCPD57HlLiSk01wjEiGdrYUZl3ZLOkqA>
X-ME-Proxy-Cause: dmFkZTE+0kAbW92mp5iwgaFDKkjXvR1HHsJaQM7CSFEPIb1tCkBJtzxo9KPoTkB2PgPm1+
    nS22AJIWL1G6qp0wmr01KDmiU95vvjQiM6jU1cel9dFUSJ0c2hWst938qkG3nhLqIfW8IZ
    97zWa4UEjGghF8VD8QO210WbWbXeOTcvdM89Znw1v54rE8O93E08cDTq3qsu0TdaVTXBhr
    JrrOl0or5IqaXb/FfOZnqRTbHdlGNbP9Xa1X7hpwJ1oWs4sQfzt/LPakwZEYoJREGyFfSa
    QS2QWUjZFSofiDmE2DXHmt34nKfhUJTlxlkjLha2PJt0fdDhTLGd2GTS7SfZxd/ORfx9Kx
    qipgglv7BXca6kV1e91n6ZCyubAs6s6eXljEg38JcMSLnNYcVWrGEppBJQG09ZYqdvw9D1
    8K+HGE655QCoTUD7s73CjnsZTStR+jPWbVQsE5/012R92c+dk8jMa1wyGU/0CbE7TfnfYU
    WF0TiFBXxv4G9ZDpPB+KV0QObZ8t1YpFuTGdtlN7T2WXJqDOn6ggz+Cs+zgOiUugZ6/Ii3
    VYeb9mqG9EA+nPXf6lKs+f//IKFwo3MFyOL3rVFsk6RnF+ZRT9fyhUiLmDJaLmwHJq9eUa
    f01z5mh3iTq4FbQsilszZWasRt67rjU9owrhMetKPKsvOYjoAjFR6K/o/qOw
X-ME-Proxy: <xmx:dfwia1Z3Zd4FiZP-QQuYCT0QkDaR7cEEwk8KbeZJNYwIeQIdksSuiw>
    <xmx:dfwia0jlsZzwYAse60I2KrgxIM4lL003tNb3pg0HfBI6N965_2VMcw>
    <xmx:dfwia3ddtiMz4rWwnjB59vOEICXwGTMi9xeY7he99CW1MfT-TML0uA>
    <xmx:dfwiazk0vbqpiTin86ayAiuI5c6dPslq54hJwlmlYhuUmAqYngiG5w>
    <xmx:dfwia8yT9o6tRLa6jm-OLbh76KPQzQc0LHnsimIQSt6mXxRuE3EY49za>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D13FAF6008E; Wed, 16 Dec 2026 16:02:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ASwDAVbeNHj7
Date: Wed, 16 Dec 2026 16:02:09 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "John Hubbard" <jhubbard@nvidia.com>, linux-mm@kvack.org,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Matthew Wilcox" <willy@infradead.org>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Message-Id: <1797454734.1.2.0@kernel.org>
In-Reply-To: <0905a1a6-a05d-4cd0-a58c-ce338ee9c667@kernel.org>
References: <20261216185153.1391-1-mason@kernel.org>
 <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
 <1797453046.1.2.0@kernel.org>
 <0905a1a6-a05d-4cd0-a58c-ce338ee9c667@kernel.org>
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 8yhizts5jd6uc6bhkxfi5c9ayorb8uhq
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 986248001B
X-HE-Tag: 1797454966-845884
X-HE-Meta: U2FsdGVkX1/5uahCfGHtGCmQitSXsbRNY4NfiyGO8ia5L4AjzjWrlDKZ6jBC4aXyLdRbtWR7djSZwEKTkG7LTickou7+95uVRP76pnedbew5wD5vF8SyCv4N0tTsRIUV4cH0kFGsqwZKThcgpRBqMCma244fZzc8Oiy3VIpSNPm56FUavLYsRFsgQ5YYi95S2iJsu/nT0H3a3ks5evXrSZzuC5fOc44PcffGeR2sm9Z57FY66+h1Rqt8WIOaX3bcSXXcKhhQo+qFnIQQiLdLou/URNfvcl9qi+6Ma6DDC6YlUsRzLsIrPjTNlrPEUPLVphtNhZfBXUNAGvxd8pCx58bVCBneeBe4nX5rbLWtvXuzFqTxXbjrGm/wuMh7B1vsIk2ogkKK4sRJX8ZKp7TPZl3TEPx6CSqbx5DVjV5rf4MN9czdXzQie6jjULihHzZl4cbGjBpytU9h1a5Ef/8WW9qqY05VoZqXnlgY/XkXQgAflqHof7yoJ+4EY83FLc/vP4ASb/1GVB7jNo6v6ybOId0ybSTF0tIkv9qpsEei73kdAxTX3qdgWA8JvNZTfEkcmnlQFMERbrOXYTNHBoYukhx5QMQfStdHcqHDtQ0YS5yunIP/Ug+g+z74Im11vEcnwlup36QlcHhWhnq0mGAVqxQ9fbR6QMd+wDK2daTENdjrXMtJp9y8kPD9x2padsTHDpbbxOthmhMI8VeEw2+RDUKgwGKpIii/vM9r77p7XWB38hqLQEl7wOTL4Tb5EaYL5tes1iuB10Ej8mf/ow8CfZddtIy1pKlHKWMLgCbidG29z2av6YqsRm90P8De/vmOgH2F+mqXwTkPvwhkO61uKTJyqrQp2aixrZdJdN6vO3zi33sSGH9OcyeyIofmyXRC/k2gelyip31bZc1lLLEaVaT+JCqT33/RmljTKKNhIN6/2Xy+oXokljrO5++yq/OaFFzjytAlS/1+hNb0CD1
 zJjB5bo4
 D4mAG1jAqURHf3xSgshA8iFWgGqYFIrHBUl+hCj7wXT0DD9jCCphe7ZR/wvQA7aFtZYoPQ2bms3GZmH3QBG9gYPK2UgJ0xaUP71rLMal4H+VShckeClQRfdtRmLbMxrbLkUJVDIqxQK7Tz5tiKFH/+OUZOlcBxH2zs/CXjmZhP6t5IPn/O1YFRRrAaX/ERtoNLT3WupncxxnaUUvygoPwaVo6hfsqyrq1HGLQUqxW7zTNbgfeCofDSQtaLocSbELD4HJS2aLdB8NdhKIoL5a7MmlKyJkMg2njWMCZCiIcr5OnOOhP+TOyl1dfH6GgjVQEr1ee96M5RWU+7FLQpwz/83JVaNB9Kkjcd7Xnxe+kXWEOv+rX1GGXl92W8/aLBmC9yeqpKM7IFgZaMx4Be0APRn7ZuR+tgraZoNXtU2tX4ul2xPNs2FPLZvyip7ALhphvyF5XUPPEqF+vIwzWAhDo8GjWe/MUUV0YsdET4ih7RYpliadZz5t806fHyYHMM1wXsk3jRL80xqUf99OcynFEBiXfJFJm62oIm3qlzEYKtVL/HGg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026, at 3:42 PM, David Hildenbrand (Arm) wrote:
> On 12/16/26 21:34, Chris Mason wrote:
>> Strictly speaking 3779fe1637ab made it possible for XFS to hit this in
>> the more common aligned case, and that's a 7.4-rc regression I added.
>
> If it fixes a 7.4 regression, then the fixes tag is incomplete I am afraid.

[ ... ]

> I can ask Linus to pick this directly, but then the Fixes tag and the commit
> message really must describe why this needs to be in 7.4.

There's an XFS patch that fixes my regression, and that one has the Fixes
tag for 3779fe1637ab:

https://lore.kernel.org/all/20261216185153.1450-2-mason@kernel.org/

That's xfs 1/2 below.  XFS has one path for block aligned direct writes
and one for unaligned.  For a killed task, here's what fixes what:

    write       broken since             fixed by
    aligned     7.4-rc6 (3779fe1637ab)   gup patch or xfs 1/2
    unaligned   6.3 (b2a72dff85fa)       gup patch or xfs 2/2

-chris

