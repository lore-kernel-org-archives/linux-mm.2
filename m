Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79852606A333
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 00:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=GQaMY0JK
Received: by kanga.kvack.org (Postfix)
	id 76F0E6B00EF; Wed, 23 Dec 2026 19:41:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 720296B05B0; Wed, 23 Dec 2026 19:41:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60EC56B05B2; Wed, 23 Dec 2026 19:41:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 367C36B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:41:35 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9DD61120966
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 00:41:34 +0000 (UTC)
X-FDA: 85577023308.10.F3D6ABC
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf07.hostedemail.com (Postfix) with ESMTP id 611BF40003
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 00:41:32 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=clyso.com header.s=google header.b=GQaMY0JK;
	spf=pass (imf07.hostedemail.com: domain of xiubo.li@clyso.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=xiubo.li@clyso.com;
	dmarc=pass (policy=quarantine) header.from=clyso.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798072892;
	b=AjGduoCQMhUGo22BNdylDxTmfDuVLcN8DehoLBqilFmHuluf7z2wpRkBQfXq2I+fzIFiRo
	SwNGuZwZEVmH3jCA+x0V2Y90Fivd71ZQaTCO7/HA/6SkVEF40SY56wbirB0cN2VAltlLff
	h1nmsVltJ2oB8Bg61npE63E3a7alFmQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798072892;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
	b=bgyyix8kedikq26vKuUjNi0EE56qCTm1b8bsSXRFuZTSUcMTs4gxhuHVqUcfFZEvIsJect
	QshXjAvSxINaAcO8fZ3DOfDW35AhcHb/hOZvJ8ZiYglK6YVbRgnlDfBhO8XjylLkMmJQaC
	wCR8/uF2sLww+7ygdxg4sKJZCmBm41U=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=clyso.com header.s=google header.b=GQaMY0JK;
	spf=pass (imf07.hostedemail.com: domain of xiubo.li@clyso.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=xiubo.li@clyso.com;
	dmarc=pass (policy=quarantine) header.from=clyso.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1468697f8f.3
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798072891; x=1798677691; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
        b=GQaMY0JK6dq4QxmnpK0s/WUjAiL4rSgrnWpQDiUF0rImbfvE7vkv0KSqBymW9xfTSk
         RY0CZXxEOBYtnAfhT2YQ/AMOCEnah2T6teh+x1hf70X59Oy/V2t2ihU4xM8I0mutpXpR
         AxFLCkWlemo0OoCDfipAQ/87kBhou+hNh9LKovE6z3paThshCFyDA9jvH5/XzpyY+tZ7
         +GNTytI35qrWuTraw1BhCUqVl6lV85Fi0Vff17u0V9/FruNX/c0r48BXpX9y9TU/mPL+
         MwtckbjbCmHuv2FnEbCDE3M1qqNOmzphmRT1J9L0Gf3hQzHjxuERAzoxxrl8eN4rS3UX
         e0cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072891; x=1798677691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
        b=AcLugw1Jcfk5opdjCxuGSXVpFUQrNreay07wTRsFYog1v3ziTBHr0p/CVGN4YizOqz
         AB1JF/3WboEr5k+MENMVX+Lov0MSnwnIfnQ7ZsXZVVi7sXRq/LtO+3RkKzuRmtQAW8fV
         /b46jPu/E6jGB/WiZkoj7X4NiryBBiyJMq6V9Z0WB0IHHSVxTAWvu37XgSYzCikNDFiq
         EbvREktb+AO5hVg9WxqMEieHkggZn2E66f/I7ShyWMCKcx+5/HAcFgZloF6A2iqs+UJf
         lKf1JSgMC3UZnp2Fy52mOA7k/FFIMBmnL3OxA/+tougYdL0VV6hPZgiokLkA1kaiPnp5
         qPXA==
X-Forwarded-Encrypted: i=1; AL+hErHJ2J7T7AG4jrvvhKOl5hnFH51JXoQ3RR5IqSItpHK96BD3c+QQ1L7CtdmG8Lzgj0tQf0RiJmVwKw==@kvack.org
X-Gm-Message-State: AB4q+uGr2RZXuXShXFBptvIQR321LYDfjZYLlO4pLYPU1qF+HYonUHY5
	N/ovJXn4+T9y0XpXnJ/9ngwECUAK7UvRClyG6lKJ79OXuqEqEy7MIey/4IPSvor6GDM=
X-Gm-Gg: AZFdTZf4y9CQ4pEJKQtddiVCNx1ESqSTsUjFOVGag48K7AGy11dw4OUioh0zTFWwS6D
	tG8MPgIBV39cMWF6VzkMxdASUp3fpBpAy4qrQq95p0zh7fmp3IniSJ6Sj0Rgw+REVDxp1aoUZBh
	1vYyyWr5oYnF5LiwylVctRSfzqb1c0N73n4+XFgoEOGVjc34Q/L+qIoiFIKGnmb12zhJkMXdQ9v
	24HJIbQiN0KvlN4CH67LnfhJH+U4NN3YyIqbKgj+OQfRZ3Rs2nAeOBSQl/6qeWo6tQc0tJ8Exiy
	lv5axlLGbe64p9voVjKwAKuOA6G9iWj9b4UlR/ZGK48fKF0+PIJIwWXan+Vnp5Xy9+V/AvKXVej
	23iD7bn9TShZTS7N2aQ1PJhmBcGSORhf+6AHvIs5w6HTXOyPKxTzJc4POb6FgbOIAp8egrXvT/v
	SWdD3mnGHQOzAanlS65ohaWTHGBRVkDJM5ucXqb1QOrw1S5ixrgnnFcah8aZNMTwAHLqqToEHvu
	qTBy85xodDyjBY3Fl7z7kbN9tn6QQLMfz8eMBMypJZzE+adc1aEHlaCMr3pHH/mbqt2XwcoVC0Y
	WOsw7bdv34jpTmOyVm/ecq/gSmFfNBl9wxmq8lON4/1Oj1UDq6t+vW+G2I8/pQ5ADweKzfNaQpZ
	qwmgLQX0TpmnA1qrzapnQ6q2qypQUHe1KoHZKCTR/2J4GuvlL+jp4+MxZsDZnXy502BfVuRA55u
	rbThlkqk0=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr133599025e9.34.1798072889713;
        Wed, 23 Dec 2026 16:41:29 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0115sm104501895ad.9.2026.12.23.16.41.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 16:41:28 -0800 (PST)
Message-ID: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
Date: Thu, 24 Dec 2026 01:41:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of
 __page_cache_alloc()
To: Aditya Merchant <adityamerchant08@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
 <20261223102126.39446-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261223102126.39446-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 611BF40003
X-Rspam-User:
X-Stat-Signature: q6jy58x31f37uuzx7b5453c7pno7nytc
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798072892-930064
X-HE-Meta: U2FsdGVkX1/HXbksCAYiQSaRzhlVInAUFFBFElGg9vVW0mV9ebXajONfk5jWlNVq3z3ATXPNnR/5VcpfxtJOfAyI3mBSQLHtZxAiZyJKRsG3HA1PjCnNkdmjxoZtqSr0lwXd+yRpfE7KO2pbjEbnj69HSXHxLeBJofGZea7oBY2FfHtWL0FqLNRSZWjwLElpGTNElpy3Cknj0ZP7XJ4ULYwx/SQGYOg6rSDHX1q9XrN0Qa/aFpJFEbDurcw1Oa0IuqBs3n0qFKKYOVlaE2VavcWAaxPaw+EZM1nGrxa87W4gKbOtrSlNtbw39/t+ko3OSC25beZRjIs36TptRHhylKtmFzJDgTOXMWjCEgISdtynOzeij7cJIFqEoi71mS2cbhT5645j1thOEH1zyW65gwzHICsLD+cegmQfawj+C7hlbJLHOwm6SKbreh3Kz7u+yl5sKcwU7ycAe0FNY89WBUXHQRj8V38u33BI/EtZ2ycboUyxebxXPWepOrvn+3g2wK2o65VBFyTvqZanp5jnpW7VLnhAsBXrP3GArQ11E0ju5iyFm+kVnzWJJwijigyXfk42PsE7ypM03MXbeqtdSyHSB8hfKXyMj2snHg3rq67Juhfc9Yl8Xyv6VE+UzqPY9t03/5slQlmbEVckgM3t5XPMbsS+izeS6RGEcZrx7Ggr4l6iDHDD69y3NqU+Jriy8jijyWLr7vXXkPDEKavqGjbAKgsmoEYW9sIEzvMYdA8znpR5QsUk+jtA9B6lsJDwBIidtvITMRiMUdeBvQRAVp4nGga7s2DUrpaqj9mSgXBsrKftgBe+o3y5leZb6fjF6mZTMfozHIDe7ProTxnIEbS5oA3VQC4cEqukT1pAoRgGmm7jr1RzJJ4X/ekwniBdKlPXjNw0gu5LdSSLA9atGF3aYX0bFFlI1BwBuvI7sx9fIgWDCnzhqIHbppXYtBIR6ar/43xEoeuQMKfKVAJ
 oih9AX2u
 dkpsN17CeBv+9y9/Dpj84i1fkTZH2uu7FH7O5e0oFvTsW5svmpTr9fDhv7Q8ZAYPn43KO5G45PskYM0PXnLu7jX3M0HWmTBUJxd4bFbkXhduVlIlNChDozOozzywZ1vnD98LFEAZjhnLnX/vOx/lMjaa1PXteTxvfQ2uQoULSemW18Kc2Yo+fs5hUS/zZXgkB9g8jRl6SiTEx2hZ98VbNX8TFO6qKIaYFnbdO/zD/KyJOAq4LxqwNngFXk6LwpWkFXvpMEPWaRRj+xSqWa2jFhXUbPtPuXUQx3ftFDzrvoXHiFDzXCfjQXlNJeVx8hEikMdkejmJmxei99+BEfBjCnDHAU1F6CZbqFM5pq7Yz5xmwehCavnVn2oQZG7GYUnQNq0t52juhXOkhqIipaW1l0l4IV6Z6TdQ0foEPuVpzgK7Aio4w/2oUycbGnRZvkABrnY6NxGQ7jzhsNuV7zKLgGJ96DWASf9ZogIEZGkD2TCJz7PbDMVDtghCyqA9uboYS1MVYoWGBv9cHAqHhfNlEWcnzFB0Rhhcw4bV0nmnnj1MSwq8jOMyHSX13MMvyG2PlzJ47hy64gdJEaOxLDFH+TTuT2iRn/Z070O9gcQPH/4/5314WaTL3lZSg3YXVQ3rJLrPc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aditya,

On 12/23/26 11:21 AM, Aditya Merchant wrote:
> Hi Xiubo, hi Alex,
> 
> Sorry for the slow reply, I was away last week.
> 
> Alex, thanks for the review and for picking up both patches.
> 
>> To be safe it's better to send a V2 to address this.
> 
> Both patches are in ceph-client/testing now (7ccf52823ddf and
> 52117d176e39). Would you like a v2 of patch 1 that also drops the
> <linux/pagemap.h> include, or a small patch on top of testing? I'll
> send whichever is easier for you.
> 

No need. I just updated it.

Thanks
- Xiubo

> Thanks,
> Aditya


