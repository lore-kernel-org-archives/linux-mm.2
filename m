Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 845B0606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PKSY8t2z
Received: by kanga.kvack.org (Postfix)
	id F31486B05B4; Sun, 20 Dec 2026 11:06:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F08C06B05B5; Sun, 20 Dec 2026 11:06:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E1E3A6B05B6; Sun, 20 Dec 2026 11:06:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B86296B05B4
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:06:31 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2A65F4119E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:31 +0000 (UTC)
X-FDA: 85564838982.12.F2CF952
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf27.hostedemail.com (Postfix) with ESMTP id 402D040006
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:29 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PKSY8t2z;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797782789;
	b=UkCeSGUzqlHAf24rEfVyD21h7r3MRV391E1Sb3i4qC6qKOY/lQYmn/Pmwl7Ezkjw2QXqwX
	Rq9PReO97Y25xN6ePA190FeBDvDe2I3MGCDg203wN9CScYJ7Q/Is/mwx5S0VHUkytQasG/
	cRET8wjiXcudNFEO6VmFKozQYh6OGvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797782789;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
	b=t5YprsPqYzRkVOuo/PceuKMUC6mTHWdY3J61byGtQQxQJSvwkuoHjSfWHLbShFuH9G9HaJ
	qf8gCpkHb0QBFQjQrDuLGz/z562x1BVI2uPG4Dotq3aFsjVy2uvrK+gXpOAji+265bi0ZL
	3UKvxa1VkIM9thaNuSJZ4gIo3XZjMJI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PKSY8t2z;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce145bdbso147571f8f.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=PKSY8t2zWQHnxFdg5zEg0Qoq3FdV/6CEzqvuYg/L30h88KidJWxOSRXWIQQCzsA241
         nX0xJCuBVLM5RzQy09KA/abqi2t4yYKPgD1Eqb4wwSHBRLjnRBYCEzUk5dWpp18IXcma
         vvN0ieeTWnVtE0w6ORM/kBMMYKegA+qvshkVE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=hFp4HXxk/QT/KOzPwkSDOSRS162McDjJ0FRTN2dNEMfANvLqMvKF//U0fU4WQCvq5f
         wANfhcOtTO8s6+btnL231s/lsaKvJTO8vTs9ccRfhgWUwJpmweOBQITHPWGWiGpAqrSZ
         3zbDn75RHvcq6pnnOCngIXle1OGBNgxzrmAOUS5wyJ/gDTpoAIwCcuLPtaruTdCmbb5B
         KBFBximStOtfR5DGERYTmj9OD5+qVfV2KRmk7aZ8ueDqTQr1pnMQ7FVPWOmaiHMb2CRI
         aktea6mHM5mxRii5qZJGzbG5OnO1Oygs2P60NCzfVgSz2oz7sVr9+9tZkUDt5Aemqy+t
         VYLw==
X-Forwarded-Encrypted: i=1; AL+hErHvZQCaf8vC0gzOfkA033AR3zjjQdqd/ROOE3RBwzN2I1Tnsu40Abu9T0xTN4STWQOjfACkWiXcNg==@kvack.org
X-Gm-Message-State: AB4q+uFo8S3FVZf0sdWXfZh/otT+FDf19iGyBArqEGSuKQot9gTj2d/4
	YgBwYkk4ZhCFtn9CsnAvdPQT2EjZoGIYwWnBljqwyFF2Q15OQ7zzsh9rEbZ7npVkaiI=
X-Gm-Gg: AZFdTZefN3ljDsaisnskPlixXyhbyPGj8I8pbsKVuuKyH28ZEPopV2TilPmHEV51HRW
	NaWHHneLq1rEy6fCUmfSft/8Yw89WYleUhmCfbh8xQLOi6sODcZy8QYO2wVwdoaPgVUI5NY77x9
	xP5VNhr1nuGDzGBudtTiGNGJzniIne6CBRAiG4Q3zFQ23kIzulSn0pKyGL137aVMiVEuM7eMOGj
	//iRsQLKJRVK0xF/X9c5TKYgQGckvTJOEiTsI1shMi1XYQWfzAbFO197F7A4Pvem7kk0Eh/Rr3G
	FVzV3N/2mR/VkYzvm46ioOx/Gm8y2Rk8r6vRxHOLXh0JYZr3FmUhRcDhK+2N6r+ISCUkwG6k/y9
	6m13KYzJ7YfuY6KWUCHiXTLoGYOSgVmqfgrPSkr6WHHnPm0+jSPG1F/XdrcjxxcIbKeBuFNosn7
	L12DYNQbR9HqDKKsuZBIla7RcAIn55AdJ787Ej8Y/YKAUB5neoN4+KoSY5XJmA7f66bzTxvHXi4
	iSJTJGD3cAQI81nx+MCA1XrgS0CuPJsKWXFeQYrY2qRv7l2dM8GB1VnPaCNgeag+bbgpXKFv1aG
	nlh/22wqE0t/672VN6uwhqoPBt6/wVl2JvATh+s8zN8YLZz3vvr9QsKGLhjWYDPn0QWoKsBC0YP
	u4kxAOlatG/Hd2UBv+bQUJX8cmTa6F3eDJgAhdSkcAnrwaZX1htfeP6q4FVSF6lsfta4G/JLkjs
	4vJEUlBMbJv/YNuTQg95PnOKBgU0XBRPo63ykqvA6HtU1IeO985lvM6xDhYH6c46JTJELHXuXf9
	fSyjG8zCNq5GwLLdJ+h/6zR7YHig5tfJETWSwh48zqTl6N6Ww6MIWnlkCMB/+gx
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 402D040006
X-Stat-Signature: zy75y7ubftu4j96odocfi44skd9xyu4e
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797782789-671437
X-HE-Meta: U2FsdGVkX19I+h4/5a1W8rYzmLJu5kXY334c4jNz/lbFWcC3usTRpxfxnDBl2B1E+JFoXFaF/T/1W3yMY0NxH467xg2mcbJiHet1dszQtjHA9nI6sMYQDNnliVDv16/1veIWQfTeJkKxBRzYp4abBkKYFXW7zAiaga9Juhw1cbqDpeu9RVpsGlIaq16Sfe/fgw8dT6KIpXam3YfE3ZyFt5SPNyrg8HVcAhCc/thHi1f8xlNT36u+4JW7W1Sojrv6kqVFlwAC1MMEMqrpF/wjtiVKe6e5uhHI333svFI1d56SzeVhL1WLRwLTps2Q6rVFiZMO5gyxnlW+Zh1lo1h0EP0VaW4hT2+RdaRIUIuJq4LkpRsgx4iu/ymUfbwdqo03VHxCgoYQsOL93DQfZNw16nKO3WhC3NLvU4uXMPU8Aw5CUK6jF62Kp8L0VUPGt6TNdFplIGMHLDlCgHLtMmSWXjUGTpVZCj2uOkt7RL4ai/ZduFv6ZUW6rUgFiFJxAvmZAYejrsKkXWZMnqSjSVDGXgxzNnmNCBLQg/KbTCCRzAsinKV22YddRTyDMsEPlJ1yL8Usfhj2Qgq6Ky9kTcI0v+x7pReFetiA21BW2rNfxwVmtW+Dqrh17gel47KXKzE8hDNz8y3Y9KQt8YexEjszogfOJGX2skS2ucRyib1uATZv59M91v1QPGPzYzE0/Ea6VebQpSU6kCb/Huzmxg+7TsXp3oliXiih4g870DgEbNiUIus6xhiMh5GMGygXjTzB3uw9qGipAczmBlLTvqoKfzkTcQBt3TRIO7E0rcOSYrd1yQpUenKwxvI1M+QzLRsWsn6K5Foyu0wZtl9JpGWygr5GxaS4/usmnf4WtPT8ZFCXyMKuWQv8mRiaEm/+adw0T1LnAIZSkWuLkZD0h+iFl+4rTTsnu+2uHsVZJtTWjC16+lSXH8jwUBsuc8KaPeRXMmdhF6qgSQ5DFRc9bXp
 J0I6ZBxu
 XE+jbioIySj6vK1SGk9GEveUQSaaxBoTrBOXcf6qS5bCwOv+bZtjaE+x2yes8c9s7nhgwzfYwWFsDh8epyBz5mQTkl8eK9OjPqHjtNbQXUzoJCmb8Q1+kk42ftuWXsc6D67cWnLNf21q/mIgYlD1XWaspCFWhiXeBlJG2pdYUImP5FTcYv3Ohb4/j+PoHgdCftXDIff7WuqGFsj2wskWazU8eIInZdPifgs+SQMDQdOMZvN5dYQLr0MXbpTgzAViXeVe4i9IHRa+dpiq8u8OYuJJYg9OqctxKZ8llDB92IpZuYRO7YU7wg/R8qzdIyJCu8NM58FQwPqhY3NMzPPtFXVRCL4qDIIhLF0U3tB24+uZLrS3L+RbmcCS7SjwWcL95HpSCTuineQGONUxT1OWvXf0kQGgiiwyah9PGjMdsVhhOWqJEc9eHlwC7ACJTFoq2xnfyZzthmlDDtyravoNb/HsgC4Qvtbv9kMpnySlx1+fel4rHj4O7tIl00siscVaf9Oho1kW+rBCyE1DIcWIWUvyfg9HhLjSwdMBfTSqLOK9+nVhwXEc1XVDQpQ1NWkjBCMJIxzON7y2bQ5iaex46+YY6GpStc86vwVeaHdbkaBGULgF6rSYcx7OwhgLF9XzdoyavJ2ZhXvgRXKJab/YPxumgK28XZiaTd/RrbuOSssxf70/Ef4HpTYHd2UX/brytHzMy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris

