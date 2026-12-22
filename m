Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6B49606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 19:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=m5aLCpUx
Received: by kanga.kvack.org (Postfix)
	id ABCBF6B05B7; Tue, 22 Dec 2026 14:02:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6D716B05B8; Tue, 22 Dec 2026 14:02:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 934D06B05B9; Tue, 22 Dec 2026 14:02:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 25C2A6B05B7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:02:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9BD3A1C566C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:26 +0000 (UTC)
X-FDA: 85572539892.14.D8A761D
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6F972140012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:24 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=m5aLCpUx;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797966144;
	b=YqjKjhlBTr5oOkZW2DF8+2XAFdy29jEdZGlB5NzE+B3X9sY8MN8+O9Jksl9HDKTh25b41I
	gH2RcMtp3DhDBtWfG2mNj7gmuu4DJtWwyXxmaARRsicgn3Y/IUvWEWjTgpG1m7oJDupvgu
	Ogp4O7WwKLznhcKhEcc/PRAc7ThLq7o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797966144;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
	b=Pmoq1aAajcJ1CNvZcsziAK6K4TYS0kP0aOu8HCDK6bUgrCuJOK55AjdutnD1L/yp/uyBsV
	1g5Wv5bG9L6QMCm2ufV9WECoh/xcTRUObakL/IX91tEOtYIwh9VzQId9ZUzTUItCOTePMj
	EDsTRwPkExM96eaLjPYXDTRQwCKp11M=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=m5aLCpUx;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso879329f8f.3
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966143; x=1798570943; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=m5aLCpUxzVRflpas4Y4Y1s0rkcqVVmOAPfre7S9jAzBhfK1/IrUtTlJFHH41pgzfLs
         5nBJ35j9L7LdLDYLxrckdQFytV8UVAKgekzHMqCBb3pmNt9TNq/b7+bKxyiqdVX2pZZF
         eapokiQERI0X2jGntZdzZXlPseZwulCbw318I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966143; x=1798570943;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=zLxsipIu0k343HjRhCsEpZ6/3cAT+GMy9FxC/cjjw4La0LpgZj3aI3Idl4xiu+zFHW
         y8WqR6+xjG0C2iMf6UeSarHZlcTiymhZy5zqUUCGI1r7mUyViCPR8HDU5phHOW/umwrk
         MLhNoxPbgZf7+iaow3dIrofVJjp3ratwpEgTHz7ooWjh2ck5MOP0YRZn90O6W+oFU8ls
         3p5990pLB4lT1BtSJoj1E1Vj2/AAfDwT5h++ujVSWGrc67+vmqhCytKA33sqLIlTEA6a
         dq7kB1nvSsqkraiuUn+CuQVar7/iPXT1sF2c3kNJBLwkV9xfHWSBW2V3HxQWZJ47Eijb
         jP0w==
X-Forwarded-Encrypted: i=1; AL+hErF0GD/DJ4kJZ0eVxCMJx2J7w1hzpwUp1Lcm7NvgbrtbXiwusYysk0cjMgiivPmO0mD2kPedoOrKEA==@kvack.org
X-Gm-Message-State: AB4q+uFYpq07j88DznuEMnnM2I5H/T1f8u2ui4x2rhUbXdyCLvZDJ52s
	TLvKXyD5WPzBHkOV8fscYZWP9LGyCBtY5LuEcVgiCLw42sCujsGWiDIFRy3xZ1Wk1bM=
X-Gm-Gg: AZFdTZd0WPDnlVvAV8bWfZZM83ROG6MzoTgo/M7lDav5uCyk81z9vCL2UNHRR54IQnH
	3hLJp8jKFfmUCkQIZSPFxu/ug4UNbWu7m/1V2V2ovS9af3IoybhJcHN18DAT+B1I3sdin+w0jDc
	8zJT32NNp2x7/vdiGJYxJqCvCXlg0nyc3svqC9cI/AtDJCib54uBiXTtrTMmS2tg+KCTU5qtYjG
	Izf+yfnsVqFgWYXjD4eCv+4galypg1uzDAIqHFsTpJ6X8cXKGRFiqlsfPolXmb3bbKwakew7zQc
	OZg5KLx1dsttpRYRqjyOPyYqL27zsQOf5dY/2tnSFZ4+y41xyJ3EDeMQRrUYyShdSsUjHCzqU8Y
	QWrv9IJLx+fxIm2Q9zkxJ0UvJRTNW9NbZWmnn2fIMnBKTebTd0icpyb/10qEB35PwxtYVBB4Vtm
	6uwfDAK6x+SFVOfAQBzHjxXaHBV87i0moB6guY8mV/j+yv6SoGQ3ZnFKpdqkjJOgUxy1XSpMPfI
	uw7c4Fgu7aARbXgIbz0ZSe4B7pb5Q7iZ1mHI/LguoqpEWcBdJZ3U3lRF5Kmu/adikqlxBXUQpbI
	g0MG5c0tuPYDsoQTS0k7n9t8gIQALZbmNxzYU/p0xtlKuomyYh099cy44J6Wy1iH6VozSsd6Sqa
	kw6WbKr/JYkU6YEMHPjAlrFeKYx1BXCXv8/AZ1eTl1Umli3moF9vjqgM+YMu8l2y5ZjoUjMPDzM
	rXc0sRX87wSRmG0jHpNVCzp/YgEvRNLAPSKfS6nDjeZsuU8QQYJ4Lad0+yaGX42BroKCb4UcnfA
	nw9xyp/ajTj
X-Received: by 2002:a05:6000:268a:b0:4f1:3e58:85bf with SMTP id ffacd0b85a97d-4f13e5889ffmr598880f8f.3.1797966143018;
        Tue, 22 Dec 2026 11:02:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm26495880f8f.20.2026.12.22.11.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:21 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:20 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/8] kho: report how much handover memory is preserved
 and restored
Message-ID: <ayrJPIDSlTV9A3l-@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.12098689162788791039.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179788894484.2551658.12098689162788791039.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6F972140012
X-Stat-Signature: iji9xgokg3p7u861qaccu7typfb9wktu
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797966144-177338
X-HE-Meta: U2FsdGVkX1892chil4Q0bxH96756S3A2DovaEwEWa+gE3T/J8TA4FFkM41WG9NVk3PWSkUkkJUZI3h9zYf4dcxXrn3b0RMUUh+ckPVeo875XzgnHX4A0JvhXVJmE1YDGTRQc28Z9E/dp/tHQYWCszRO7vdw+4lrNDw4u6AdKrT6tmNbyKN7eC46yuHYmq6Qqy2RJYc9iIG54DRFbJrgzlJTyj/gC15Qt/UwBebXM3jhJJqeIYbYYM3jDg+m/ocUbrIR1kMHu1jzZDxxBO7DdnpaacvbyRa21GLUrEo5n5V1FfDikFhDSJ2DjWZT/5IzuwKxbnKVPugYRiW2sCDayHr0s8PbpT7COjX5175TuATuNaUFAlgct0ASGqtokFhWNYqx7X5NuYPK6NmPCe4XmwHWxwsTCR/i4+Vk9EW3+9oKikUBn/9f1W48S/FODif5XvTeP7rsR7gzCV9lMcsMTbFEHMzOSPfXa03Ef4xHbI7NnT0Na5x/7dsTDug9wbtSf/u9CjvMb7aWq5NkaXQoyGs5oNTj36bFYUdMry4GdrDDoWtLNlGA1XpyH/0OEE5nGRCqgG6y5lQ3MfC0Lp5CnQNIZGFOBTb42LdNP3NQF4w6aHN3aFOkOFcM2SpLs1heMoIMW1GEKsZpQe4WtHyfqLLTswV6syjItrhr5TKBk77vGUUHH8STpa5PfxIqXUqZYXVpAN5WdR7C3/5updDvBIMXIpl9kBrjfqpT3frOIfEzgjpug3F9ur7TFlQVMAE8flKzcYJT+8R4jHhoI0OrMhDCKunCQoRM23R8NrovDGhliBHUp7S8U/jEMtc1h2hH/LZ60ukAfrK6UdjL3StGSq4KwDbalit9/FbKxuNHOi7Y/pXupHud0/br/F5KWwWecJlhHPuShTChkQ46aMhHrB5Xh+RqYDiTVOL4/v2GEJj7m04xz3FgOsN+PbvFgZHMeHsKRRpkv8TVqlKWEDcA
 Pn5ljbeL
 QjysfLDEDwiQ7BnB03TOHn4PB1kE5wkp6Fck3XA0WHAMK9XJOT8H+J9KtMS3FqOOwOQFv7pWFoFeM1VEqwTc6XWHYKxspjFn4fJxfdd2cr6Xn6+prwmYtoJUxrPz3Coe13BqYUkUuoxrZNdhbbVyAQC6gLfWA3yI7rzge2WnSzZvpJbAB9jhX1+IyIzL6v4cxCJrGh4trGW2DKBRs9tUMP01D1oTkJjjaV2ej72WMI/Yr7qVyPad9xYhW1c6laBTBnkRCw8NupHEt5f/uKbREmC732BWhrDhtUcryTzFI4wGOsdkyGiydMGQNtW6hIypxDBwMHM2fkCuBrnP5safu34tzzqnlNeznIviMASqMh8Zg4sTM2CyHe72V9EtcvhVYRwZhD/FW34SWQqiD1eRo8hTxipVFwrXbHXC3CcR1NwzoZKiJyag2Kfi/XELuWRPu8u6QWTURUjlsmiHSFGvTbQIbz35lKVeBYGNXe7JBYpgTrH6S+869oXsdOF0xnZrbSvbhX9loPjH77sDWoMQI7Gzr9YUWyWsKnyfkXAM9aWpo0+hO0ANhjnNoNEqMY3Com8SK+lcSQIYS9hKSFCqrpOZRM3HQRQQugf0DPak8+3tUlhYTLkA6P/67kJ4kpcu+lwSZQUyaUJ2GIDbC2R0NEiyhV1uXEr9tFa09a2rm8uhk0sJau2AZPkQiNnkD5I/go3HR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>I would clarify that restored_size includes memory restored and freed,
>and that both are 0 if the handover failed before reserving memory.

Will do.

>Move this right after memblock_reserve() succeeds, since a failure in
>memblock_reserved_mark_noinit() leaves the range reserved in memblock.

Good point, I'll move it in v4.

Thanks for all of the reviews!

Chris

