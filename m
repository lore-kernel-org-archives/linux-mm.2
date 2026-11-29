Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE6AE606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tEzJHJEm
Received: by kanga.kvack.org (Postfix)
	id C14446B05B3; Sun, 29 Nov 2026 00:21:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC5516B05B4; Sun, 29 Nov 2026 00:21:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8D126B05B5; Sun, 29 Nov 2026 00:21:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1DED06B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:21:19 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8E91DC081E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:21:18 +0000 (UTC)
X-FDA: 85487008236.06.C5D03B0
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id AB78F140003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:21:16 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tEzJHJEm;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795929676;
	b=eJKxVZt0JMykSx3vGJS9GJ9G9k/1XBxpXraEkaMx6jr9KHnJub1xYuQ6xjAYolMTDpmlwo
	yi2WWAg/ca5rUbKmi6EHmTouhQlBuFcBePwwBxLO3YvJA8lQxP29Fh/pm9M4Yrq7VmkLzC
	n9MVVplR2b1n4p6ne60hjzHiT0WUFg4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795929676;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IYw01PHk9RMJHthy0gSw6B5M2B+JQ+uuoFp5Y+I2ldw=;
	b=Pd+AfK7HYSEZsovEbCGRKhFjtL0/yMW8mm+95wgRje7GiI2PSEUlcMdDdsiQ7Ylo+vgYHs
	hW4ELt/8HIxrVzXxKIchNn39ijh8p0LcLDDnGaTSIaOKPIDMPzXfeRTofRllEMKpbAigIB
	KJFY7muNhw1ystKIHltzyeqzF1p2nm4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tEzJHJEm;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b503e2a87bso95048907b3.3
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929676; x=1796534476; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IYw01PHk9RMJHthy0gSw6B5M2B+JQ+uuoFp5Y+I2ldw=;
        b=tEzJHJEmJYZ4EywsEbat09IR1BeoGnNsQLE0REvTye0xggWLAJSCZWw0kReJZuSqYB
         5SLnQ8Ds3623KiYPu17QyNU/EmtbJZmmVfIfWrGdJnNt7cdnQ125Ghd+zbhVFGgbP1GT
         MCDEZg+HYZuS/wuTg+Y9eC1I3yMjaFQgMIyh0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929676; x=1796534476;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYw01PHk9RMJHthy0gSw6B5M2B+JQ+uuoFp5Y+I2ldw=;
        b=0QwWDA2yykofSjIQYBvmKMRhQQYMg3llPpwxNvqAJf+ee3f9rWnFJ0ITYfOgA4pCM2
         b3CWbgXmmyyqLfLMso0sSDrx1bZC1ZVx9D+9wEdO62j3PQPclA6BsWAmdzV0RBazs/R2
         YLvsuKIW6yqbTacmrQt7wWgaywd0vy8ZXhigV6NZYsP2kUx9DLtKQNTYQwnzpv8AvLbh
         0pd5wqd5lWlkI9GsGwy9R7k1ABp5DMu9aMu0XsFyQxroXj5VCZZ32QBgUm11NWxnUB87
         aAmrF61OjGOc8j3SgxCu2gmWqrStBLlUl91O5aEkYYfu9tin/9bWCJd+3H/nhMC2e7OU
         hwBA==
X-Forwarded-Encrypted: i=1; AL+hErHeXDnBIwWBYsMdxCnP3xda6hjMjKdrSCf2mYvu0HZnk/7zxB87oPfJQ1WY/ck/NhVstGj5U736Dw==@kvack.org
X-Gm-Message-State: APuU4Z+BzOOTbirWx8fABNWUVl6SZ8aXokqdBXb5hPQVjqUM6362POo4
	L0PP+AhfERo7DhI4Kr6GbNSMrxo6g4txN6mqSpZZ4hADJwWfSgIRXSN1hS5MkSTyC01oPtYOjbS
	+A1DyOnZKGLSQ5A9bXQ==
X-Gm-Gg: AZFdTZcroeejkzOyiAuNBSwvlCmmHxei9UKLBvx7fj+geMQM8eguEf0S2Xaasf+zk9J
	QhxK2dskLt9wmuAbY1/VYscUeTtTY687rZmaFXNazIgwCcOJaUS+LJGq/V17rr74sJoc2BqkL4e
	NgpNXP7iRbR/eXVIK5l3q6Y5Gm7fvJ5F1pY9q6wL0crdAn1ofCLN5ntEDZTb99/Wtia/ddmPDwJ
	wroBplXKn5yIZhLdeEjUw27rYo2aiPfgJteQJT6foyQIPKzNTOp0JoZfRrGZXun+wFC/ackpu7r
	+ccyi3/EIXTqGxUAPyvT93qVQW2jpivxMKuSpzx359WV5q6b4jyFYDQLeLfZjb5YabBkmUyyKi+
	4j+Fw+YeaUgenb/u+ehn6Bh6di2GQZZi/UV1013ofHm9G8ogRxwAQWtZlkNuB91hyI3sUvgsQkc
	9Jph+vN2FgrfmMEE8hAxc+IANHi12vI9AlQ8dWMWLLBTIcuoJ1N71Vj7PcZtWH/UDBNHmNbUg0q
	ev7Pp1j932VfR+G/FUWTIL4Vl3o2FBlZubBBLXSNZjeS+cHIm3REZCD1TuxuxdssNsV/kMLRLMC
	Iqh4ONy4cwlcTX+dJlSI0NwFDiMLGLdBh7DO6JW5ENaVEaRzL3NLB5CvvN9IND/1L1AQpQPh88+
	6MkwUqXc+sXs8krIwutjIZuShXjFvcr6FykwuYvTt+oTAeFjviidzIoXL2qA03ruo7AmLVJT2uY
	QKXJFFOVVNl8IAo+VEeDZ7mU6ul0ycQDkODhxpWVgeyQqir1Nxyug9milXzvRyjHLU+TzMURZsf
	NDh0vAIZ+ECw3TKFNFWcLg=
X-Received: by 2002:a05:690c:c9b:b0:8b4:d8f4:8cba with SMTP id 00721157ae682-8b5205041d4mr136900727b3.59.1795929675921;
        Sat, 28 Nov 2026 21:21:15 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520309d3esm113870017b3.30.2026.11.28.21.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:21:14 -0800 (PST)
Date: Sat, 28 Nov 2026 21:21:11 -0800
From: Chris Down <chris@chrisdown.name>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
	Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <8b6e489a-eb73-4b2a-ac65-dfadc8c73bfc@kernel.org>
References: <cover.1794506262.git.chris@chrisdown.name>
	<8b6e489a-eb73-4b2a-ac65-dfadc8c73bfc@kernel.org>
Message-ID: <awu2R73hy6gULDkz@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 1mtu53pug65kurxah7wax6ip39fgwtcj
X-Rspamd-Queue-Id: AB78F140003
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795929676-987042
X-HE-Meta: U2FsdGVkX1/lsyYOVHg0tYdqTdcLCAfus/lsXMYtEbJolcjzDMsTHdqk3k5WnvwX1wWuvszr/o/SPmOEvYLd2Lt/NLYb8Cm9D80K9psZtHBg6psRi5YfZRU9I9CWGYDYNjP3fUmvORdHAkBN6hjxe5yp5HJeS9LfUl2iR+xQ0QzDrANnsmsFy3K639ec8UiM3t+ENAWUoYPGAjTybwyiGGhmdxHwbRzDvuaTMoIDHxIswyzEnBJdTClJ6kiSYxlFnifc+pyahoOPAi6SrA4XXLgoArbXU5n9pmT6Xae2+tfhIUyH2C+kOXU7c0gcF3gClJdxIEbkDdV4IecCE3sXu2riqBNq5QAD2Ffz61hxfYz0PzEV+tFC693MOt2PMxg2ul6uEqRAVuZjA/IW85ADPaK5LYnNmEfVEA80gt4bxuyFbf8AHR50PNVpUg77Shpw0rsRfyUkls7q1NcmKz/arKJMM05ZDSsKze47NHf5xTO4aiTnjKmC5lLbdPGxVgv7j+oGi4PXQjmwq8/GAVZ7Kec38yua1cYKu0ZLYe/BXNB1GaQGxjaqk5RE6edMzOJ5q9SZ++Z/g59ljtMkkWKZ1rm/VD20kgYlJWznO6D4QmncFP+Is5Pej1xVMT1Imfe+uUu8djRWrunZ1IsoYhFdqAT+vhsYmSZa/zSQj+9mELm55K4bQasBDm4gOHQwVWyr1IuBcwx2Zi17/pAHNWSPdr34fth51YEJ5ckcFnBxB6TRQrrJQiRmk3K8/UCtHWGR5H4LLT9f7Ozl25Rgb1Ge0wI1kcdD2WE2BPOy4m9PpQPzL0rXGmtj8+J8Q7VWmZDa8aU+x+m34Di26ZGkNmMIESrFJfMyCd7YG/Pb8ABTaY2CXy92hndai4mVxh+9hvYHRRgc7aZyBWF/FgTzHLzR0ZDUpn9OIdTZbKPUscS/GVStPDLq51yPglPPivYj83NQ5/DLa3WJTeN3FJdHeFZ
 ni6T3xvx
 A8KcBQ4GrjAkQOHw3LtQYkcZduiXtPMCWoSwxxtXXb+2elsngnWEyFbm1vMkxRgRmWgujBvH6eXrVg79bq3emeCwjP7TYoNvp84Mt4+eXY/moOyr3NydmTJWGMsNaIqXj3YhAb5RCySF/oh6rZLgdDJII82pGR8hydpL0GL9bUW2nZmKAkk1qUFwnt+r9NAwdXv7gJTBDScbtBIziTlQ99Jufw2elyvAIWdQNBDtjUYZgaGH83zME3NCbOgzTcgFX0+Q2j4qttBsKUimRtYH/T1FPbC8dza20YEutGbGz+4eJJXcSMrXPslOfAAZF4Ey6Rt/pIdCGNeEsBZVAo7NM2i2AOl8AoNtbUXAfBufQm0tR7WfYyjepHPtL0Jdl1ehhYoutRifAqiBdDXT4TfygID8ykL6JVYc3MesyHKmg5m6mTh+ZYrCzzEA83db8id6rRCm4zNufjwm26d1LMxA0Qg6DSGYujzvliEVYcK4M4yyygKvUIVJ/ukhsSFk57kUBw2JHkunFzBeh9/nxz39Ajhdq5RugvL65zQrtXublrIAc81sSsLT/9v2HJsjXZEU07txM6Vs+C8m6wwoMwUd1H8nueUCoyM4m8L7athhLXN3aNbgkkGuip1a75AM/aRmtaANnnmWZhlJHYCi8OJDDLTYJpW5RRK2Kuyi+CjYUpf6+sRZM4oIYGaK2QUXo7IzQv/b3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vlastimil,

Vlastimil Babka (SUSE) writes:
>I'm not thrilled about the "default to on". We usually do these features
>opt-in. Now our distro kernel would likely need to have these "disable this"
>options in the default command line, with documentation to remove it for a
>hardened setup.
>
>But yeah doing it opt-in, the hardened setups would now have to start
>passing the extra params to enable this, even if until now enabling the
>config option was enough. Also not great, but we can argue they are still
>the minority?
>
>Of course there's always the possibility of adding another _DEFAUT_ON
>configs. Not great either. Sigh.

Yes, it is ugly. Given that Harry asked for one of those [1], how about
a single SLAB_HARDENING_DEFAULT_ON for both features in v4? With it set
to n, a distro kernel can build them in and a hardened setup only needs
to add slab_hardening=on (slab_hardening= will replace slab_buckets=
and kmalloc_partition= in v4, as Marco suggested [2]).

It can still default to y in order that existing configs don't quietly lose
these features. The downside is that SLAB_BUCKETS defaults to
SLAB_FREELIST_HARDENED, which this series makes default y, so a defconfig
kernel would get the buckets built in and on at boot. Or would you rather
have n anyway, with hardening.config setting it to y?

Thanks!

Chris

[1] https://lore.kernel.org/r/avdbfEfQHpF9Ez-e@thinkstation
[2] https://lore.kernel.org/r/CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com

