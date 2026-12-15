Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DC5E606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oVhOmOT/
Received: by kanga.kvack.org (Postfix)
	id 4CA856B05B6; Tue, 15 Dec 2026 06:48:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47A026B05B7; Tue, 15 Dec 2026 06:48:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B6E46B05B8; Tue, 15 Dec 2026 06:48:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1BEB76B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:48:45 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 97D7C1C1DF3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:48:44 +0000 (UTC)
X-FDA: 85546045368.26.0BCF434
Received: from mta1.migadu.com (out-99.mta1.migadu.com [95.215.58.99])
	by imf06.hostedemail.com (Postfix) with ESMTP id 61E62180009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:48:42 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="oVhOmOT/";
	spf=pass (imf06.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.99 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797335322;
	b=XnZEcm7jX8FQFLIkjwpYAMEBlh2uJqQdcXLa2MxD9IK+200ZWdotb5mlW0d4AiIJLtM4jA
	K+ED2jhRqqePm5RH50eRE46Zkrc1hHO029tx5CFUMOJJU5dzfbC/24Dpi9flrmxWKCTYn5
	nXII9gXierNG2i+8ccl78RUoiaA/PFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797335322;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VXQNYT+QiNgUkfuWVnaGsVmwIMbp3ub1Yd5ehod8Byo=;
	b=rWPDk0S7c2k9baQWOoR2BBGldmlEgBiO9X270C64avWC9k66rtlDtapaEaVQAwaM1XfiVG
	Kxye/ebWj/UUWocJ9XA7LKoQw1F4ketnOkInt/0LaeP0151ZCCwMpjTfDEm7uElM+t2O2T
	19dNjR5E+7OVS11jmzCf/Q2DG1dMvJ0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="oVhOmOT/";
	spf=pass (imf06.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.99 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=VXQNYT+QiNgUkfuWVnaGsVmwIMbp3ub1Yd5ehod8Byo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797335320; v=1; x=1797940120;
 b=oVhOmOT/bgMsOBsStPcq4eQIN0bE4V6cE5Df30CfSlgfv8q74ni5bL1t154tunYD2ee+rWhL
 dprcB2n+C7h0XoGm9rCLsnx2t+chdBS3PjntIQR7bAqZY/Hy2NMBilb1p4Ii4aaSfaGzzlsnuqT
 vLxDeAb7/+QdlxxyfmfvqLHo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 49da5ddfe33d2f3c;
	Tue, 15 Dec 2026 11:48:40 +0000
X-Mizu-Trace-ID: 49da5ddfe33d2f3c
X-Migadu-Flow: FLOW_OUT
Message-ID: <49371b6c-60ce-4893-b566-e8bc32031c1b@linux.dev>
Date: Tue, 15 Dec 2026 19:48:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] mm/huge_memory: skip huge leaf check at unchanged VMA
 start
To: Offihito <gserdar734@gmail.com>
Cc: linux-mm@kvack.org, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, akpm@linux-foundation.org,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 david@kernel.org
References: <20261214151843.292318-1-gserdar734@gmail.com>
Content-Language: en-US
From: Lance Yang <lance.yang@linux.dev>
In-Reply-To: <20261214151843.292318-1-gserdar734@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: cryep71a9kqrn3zzygk9b9ibb17sm8bs
X-Rspam-User:
X-Rspamd-Queue-Id: 61E62180009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797335322-918446
X-HE-Meta: U2FsdGVkX19v07MpXrj2mkcrkm7JHmXibtE/EaY/yRbXnCOlOXpki4L55Y0EEPQMH+tdkhCT/9/k24dHkYJvTVdSlu69mUryQvGMvqO0mzEP9GF08J2eJUz+B/EbjMwCm3DkRal1amB1GQ6rTtkAEDySsY0N5vPIeveICQQpdVWa3o0cnM/qbDJQK5/7DEj671z3lGYKs0yM77LhKMoY8v1+NmPglHMti8AyqVx5BBJX5hG1fqSPluqd5UaDti5lVJjCyPxrYQJj1oc6dKGRwFFyFlAgv8DafT2wbqIXl6g5F0ZwCHLYTCUhj42UwvW9cKksnBVacYeMoUWEr+Kms8Bu5wembgXkw2wpN97Jxu6yJDdmGwXajfff/6LLyY7QNSkrLgRx8y1kXpJOxHg+fhWAImBh2XRg7SYTcAeTmvYSLh5zJHz8x8qQL3wRjtQB/uTnuWlRoEk9RXzMP6UoWnF+lGr84AcYJBxU77AHPZE4cL+OBz7BSsxhoOuD8pX8Wu+flRlZ60XCXQFD9nYuLYnEwHmjEhmoA9MgcqGumw0+MiTJSF/3HLtTV9FN8KjkRO3h5t4ku7+nTIBduHqmEaQxpup+UE6LQIzb3yBHuh2Zj6XmcLB48v1z6g+SLwNl9ig2ztWuofJWJwoKBG5jzcaCXnRQqpOdvTZNcuxkPalyGs85R+kVueHS82cgHhR+0EsZ7eMCvp4uf4BA95U3K9OEKyAy2M9NoIpAWYYPnal4X5lcBGGSz3dHabqE4wCF7IquC38KoNj04+0FcuN2bctHL0QRHAUCoKM6nLEf9scTH9Zx1a38C0PkQnHT40YJdyQGluq0XeU7EWGnRIncTnGvGXWw7SAxS/tfQ6v5/bEPX+iJlx+ThzBuW7IpIHWH2nXihPdLM5izZDPFq4eJhWXbgmIjKkTeEX1IBUanxeIQYlkw/l6H9lrH6GLL8Mf7ZZqwJ8gcEB90/HpCQmQ
 wtaGEjeo
 /zJeuDWfPWAu/ofGKxzuEeis4oohXxDBdXAIz30HRNZwXBx/2XEe6fEKG4WvJ7kHiRIT2kE5UWmQC+rVznJdw2COmz2SpMdwhs2BZWAROfHRc2BgZ3ILAwkpOv+a9xZ2Ljdjx+QxOx4uU4JJ1ipNPxbql9whsTC4besrd4y59rpHgEgmO3ct6KRIvj7YFfVgQd8Sun4CwLdZA/EaXqFIUcX1PEEr/jaqC+uO06wY6eb9pyuoyiBUWbOaNFbWEwaTYwydSTWuNGryBSaBpZ/j3ywM9USMrHogLI7WUvnyuU+n0GTb4sq/HwlBIRhzaOsk5Io4oHUSPJmKLs8lYGJrnk0oD/Sj0Gni93G9qfOjpYAiBGguh6AapNng1S4cuvvbOLaoO+gQJHJW9stduvnysuPksOPgkb9TPU6OILqrfXNKT7hIKKedWsUTORo7DHcaxZjL80m16OYb8UY1FXDcfL4UpuetzldgX+DhKXfNsAkiLa6w65hFCkaiQWTH+28YyqZY+ZfCtnz1XAJlKqI8lfK+3FX6vv/xRtiJ/Cvn/3IrNvJIVhvpq5ISkrybRaX3w8hEtOOqD4/ZtmUIa4IpVeW9G9m0IXx71HWvQ9YzZ/6xioeU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/14 23:18, Offihito wrote:
[...]
> Signed-off-by: Offihito <gserdar734@gmail.com>

SoB needs a real name. Please don’t forget next time :D

