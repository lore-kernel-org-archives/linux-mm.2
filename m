Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D363606A325
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QfvpR8JU
Received: by kanga.kvack.org (Postfix)
	id DF8246B05B3; Sun, 20 Dec 2026 11:06:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD03A6B05B4; Sun, 20 Dec 2026 11:06:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE60F6B05B5; Sun, 20 Dec 2026 11:06:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A7C666B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:06:30 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 236BF1409EB
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:25 +0000 (UTC)
X-FDA: 85564838730.04.28E4132
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf06.hostedemail.com (Postfix) with ESMTP id 22858180005
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:22 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=QfvpR8JU;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797782783;
	b=QAAGV1YBghMotyo2hvL19GLjNOsqAfSZJOMpQ8SjqWIa/dHGtYGDSkFhQ61lOdGjjfFCdv
	j5lUFPDHa5eVqpzo/c2eMC4ZO6Q7PAAv16LRLT99l7BZaIioyK1y0HBA6PtBnWXng+YceQ
	daMr1zegcCeG1AgVLbIeZ93DnmeEJo8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797782783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
	b=8IgdxH0fmPRbzOBrL06mn4x3dUpO967VL86KEM8MFy+iouvum5jLOBvlsyBJ9hz+6Y1K9I
	W1kKM6yb6psAn8WNl6oRfTUcT4GgUu1yKaCWDW5LiwKIwGgitWP6kymV/7mBi99VfAMPqH
	hhbfbt6AU4EFPj2vQIUKkHjW1gXOL8E=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=QfvpR8JU;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd999df950so24725845e9.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=QfvpR8JU1TDmeK9kdcDQ5bxK5ulH9gc95CtZ06K0e73NK+7AGZIAWCXhcTbHcCA+8R
         SQ7SnRoXS8rTpuoegdcbRIIqRZNOqAjyV11BQLtzzJ73UzACYsPVS2WNw0XvrOHakDax
         71I/btGpowtBxjOgKMN0fYRqrsedZHFuDgcO4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=v0r7xuYyccewtWKnfVXPvvsIMxpbthl8tsBSJt+uDgsKjyM9mEwM2Q9t/s2uh/jLdh
         ireb5rmWKlkEwWY1BExnRgqqS6a4xCuxbJ0uK3Hhi0iiz3m1/45wOjZT6JwD+2uGdG38
         irQVrcwotOKfQ8ZmgOxbc+Lid9Rp+tV/oXhzbQif5FDpc54nW2JWYSGMSdIKlyIlvn4p
         PCqc7C7uYY1xw+IewsRGW0xSrGnp0AYTfn9ZtXee3PjIJuJYlIQv60hTNnPoAc5awcGj
         u/z5dloQOcnslqcrcLgUpbrjBpTKi6sSF7JMGNHi/jTyWT/h+jMzcJ+fVjcffUVk0wqj
         y/4g==
X-Forwarded-Encrypted: i=1; AL+hErHWM6H7aoUso0Q8IMQiznBtBTfG0qPYdux1+2LkjZcTFMajGfQUppcSPWBYKxioXgGCPowFGamq4Q==@kvack.org
X-Gm-Message-State: AB4q+uFn6pe6VmyeblcFXjIHkxbCgbVeLTqz3w8GSjl9cxKksB0EfWw8
	cMUtyCYLElY+C2iCsdOTiJdoizkTeMwYiXv2hb3f1jg8VwZNGrGPZxd1dj2XSVM15sQ=
X-Gm-Gg: AZFdTZf81C8bMh70jvPZyX/IQae3dYe7uh1m2tnRLIgCm6gj8ZdxdAw6ikmruVymsj5
	1oT1QHEppavZ773bCW8aCpuXiN0lBKaFJjcE3g+XPCq+dH3DvPZqKGx0UzycFdJUkPxsrukZskS
	ihiwa588g3MBAcofciZkfobLm3zbLqq3sK10QuQqAL/gpnpOHBeffymJwcGb06Ynm0nmUDBeO4P
	Txu81Kk4L2MTTNQOFw4v7ITpgB/MzEVLN00bJwvmoqWhmGeZnbLmV29WcgwgZL1Eof8gL0UjRTo
	5enxvkSiv0olDus3m4hgTGoLBXFfzPk7NXXSdN8+77E8CBTLEfYVA/v3scfOOTmFQxDtAb5rpgL
	YIYavNrOTYjHnUppPtBhi+BCyA3JS5Y6p1pdEjLfKihaINBw9fcrZCf08YpTHCcg69JXDRtuMF0
	yYeccYJwhLJjSld8JD05qEf2hD9VYi+CuA0coyQ0GF4KK8NgMwg8feK9hIoKK5F0J3HCdmlCIdF
	Y9KOjnjtDrzpzBVWaD4PCpG9n+V1LfuU6G1TwV/EVXz4hNDCiQzL58ge+dqfkLw7VykGSstl6IH
	a6AhVQbzeDmmdXpLqRICSh9TQea0E7+PhTGu7wU7BRufE6epcf/PPnSoxO5fbmeauFNzF6/WdM2
	/bc54rT/h801lhwHbM+oChH5mQybi+UKHBzW+3sGdusmJRhNhr7FoYFAn+Sj1v1YlyCfIPLfVR4
	egKVYcICIrq7pWDrQo7XNe0LN27g4OsWNTGan9sGzjSrKOzV420OFxKOAtuhtXIA/6o9b+wbl63
	cDbqwAj7iEMTsygkrqERj2AQuiUkGz82o/E7SDUkng=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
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
	Peter Zijlstra <peterz@infradead.org>,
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
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Queue-Id: 22858180005
X-Stat-Signature: n7qncs6zkfpp7qchr4e6as9scj7775oj
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797782782-271588
X-HE-Meta: U2FsdGVkX18OOEqB9/VJD+FAD3Ds+tVG3k497pkxETn9cd5Kxx4a6rBhoGbVBlq8rp1j3xf47JWRp+YiSu/w6C9Rb3w8BWNS2cmTaCKA9XkzPVAPirIpWxiDo4uhKq5AI/hNqbfIXbLEMlE5Ee2r9+uH7eMCjfY1tl0trGrS0H5cdT620MyKil3GfsQ5ErN/wVGSi3qxkm1wQtoN88S3iud3GzY386HGoktpSycz2MVO2rwR8RwM6lsT+bZN2v3sohob/o+X9YwguXCqbjuKOaGs0Dz+3zVd0DxOPjdF6fjmh/1lbesJNrMvWAlNhmWI7WR80ZEQJxCG7Bax0xWpZumiNoMXQpdWoqq4sQyFdyy83ll9Hp9uKm7sBOZ4cLU3KrEWgysM7enNjQpTlDqu2DsPp9VYEIHlTovtUOcf+EVUCIXooAtieFFfN2Bsw2mpyeby45xKOx/Swrc9mhbgB1VJNxy+f5otBxRuVXgkby3TNYqLaKJ/SU4s/yRdxs8i6t6OWiDVs4zq7EinsqpzmAPr87bdT6MtpVpDgq2JbuQob209gEQuvBYFJxQT19MeWE9o15w3ORPtcv4beZgb2gSKhprZX8Q7VwAko2oKdU3MmcsRI7AvQ8/H6U9fst0HvqOrkR5BtgM+yn8HRz02u616eLCwjv7mMmSNn38TO3VsdyeBNzOwmwuOey9muyuV9ldw6BK4uiz25UPpbSzx8vY6YTDbyzatiVOjeeCPjY4A1louh9HL3aLLJatjZB5KhY4pmQ+2mkHylmpkL6oExZHLhVRbPsijfdHrDmrja2W3HZwk4yROl1Jbz8jZQjKg8jscLP8ctZLZZlRhJWgQTPz+nRo7g3IqgexzDyQAdbbEdvj+yAubpeaYihVXHd9pEwEkjIdWJCDPkoRy89IZ6H2jKruRWig5z1K9fjzRlGlGvdnj/Kv/CA0rMis5hpfiZP4U3tiXH/GroBvKVlF
 xxvV6/M2
 LNBgn/hTXX3dXVP5XwZMMR9PSgnADkO6NejFjdy4g4o+JXY4GmzieAN1IVG+UjNDK69LIfenirBIWLmrkg79LO1mH+7nT466IsbCazkbtRiLtHqeFy6MOOlwXFxDnx1Q+hLgTcIn+LAnK3UlPeX+wy5EotiqypedBL8jLH11TzaBimdrWJ9Q9JEth25pHgSACdew2ggovS35m/FzhfUihPLx4cXBuDPgKd0nvU/9roxDwRWdpahG0YNtCs1zbX+qqKYxWLsECko19KxNz1r1ujvrNE+h8XyN0QisYUdSFtmY+eROGyf6xpg0Fjzv6CdDyko4+XgKzMO/oLxr8Xt8Kex0YbJftc8r8ROfGwf8yh82/t0rxe5qEITC5zPZPx8LvX4322k6bC9JWFQZbgBOfv524Ef2jpmqf+iqH7YwMZt9KpnSNC57U3xY5A4fPV/uF2Zlosw9FdCLxgD+nslLEP1NyibWbk4LlaEK69B7R8Yv+4LBo2SrcOnhH7Ba0vZOPulxDL18ifl6+ZYlcBj13cTAwiRBDGwrHvEle+eoKuLZbr4Ipb3InlVvfSHfBPQkvav9T6RPb9dc8VFAawVjzsw8oJY86l+VHrE08M1KeyjPESusVM09jTr5QzELKxJbND6CAAVgSyC9c6frFJmIzsxWanlDiKRIRp/3r
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.

