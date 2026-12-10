Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E407606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jw8GGqHu
Received: by kanga.kvack.org (Postfix)
	id 29FE36B0657; Wed,  9 Dec 2026 21:57:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2509F6B0659; Wed,  9 Dec 2026 21:57:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 140396B065A; Wed,  9 Dec 2026 21:57:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A33BF6B0657
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:57:17 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2295DA81B7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:57:17 +0000 (UTC)
X-FDA: 85526562114.05.530B8A0
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	by imf05.hostedemail.com (Postfix) with ESMTP id 322A6100004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:57:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jw8GGqHu;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796871435;
	b=aVbQbLezTrkw08gZJV7fdfD+8aK6zKKiinyXHP3LQadNs2RH1dnWkxsFxJ2XkGXkrEgl/d
	BhP5YKDM+riI425gh8WG15mooB2eKHUobi9lB8d82KUJJ49NmhcaFxvqyi1M6kfoQ/e94U
	ly476twp7+/kuJ+f0ZnqjGemYWhPK6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796871435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
	b=V++EAkQHIG4VrPvTNUGJxh3i7+IKSPL2t1EV9xmBa7dprND1aJHr/NZf5qR0TfLu6PKnbz
	QgXJM38fXmPdYLXLbyL8mHaUqLaKscpCpf1VQEN48A//z4T0YNI0Y3xgHXzwnszgLJoWYZ
	JwliTX8xm8agUi3pbo+l1FGe4UUY63E=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jw8GGqHu;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b10d24345dso13753467b3.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=jw8GGqHuZYdqWNrkwrBhJJuQ4WMoJ2NdUBn/wOLF6O/lFUwa8nwZ4SzZeTWKb5I/mi
         +g4kTuw1ZtXP1SFL656smebIU/CtUc4f+T4hy9CRM1czzOsn0G9W66xz6pYfJ53HgQNb
         r3q77xvRLrKl/C7cmmnpC0L5dkucAxLvzb4M4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=BnKzqXzBHeJjV88OKsgT8kMcA9LWsbXuxubzDBXkXU0fAMVM3ksOO15aRVzJzYXFDe
         vDlIuU9PkZ52o7wjPzE0iGl5CXa9/d82D8wspDje0whpD8UxBj59aYXBY4LnfHPee6xu
         f1YMQ1cKz98K4/SQBZDOrYi4QC+viFvgB+HdLCgKo+A91Ldo9XE1CewI+SamHZkmS85W
         6Awg4jgE4Q87pv38a4uC9C0dK7gRt3A/ZmVVRco0QYIVG8ChhQHHnFZ+8QPilI1aSImc
         VCxnIR1Ie8cFptXzOtQnpFyrNvcN0c5TSLwhD4TAEmE3xF/TGf3ziCVe3TJxcjcLdq26
         tDvg==
X-Forwarded-Encrypted: i=1; AL+hErGhZIvsL4JRmnsU1Gi+XyGIHWiAytJm2zGjSBtKWlC2w+PXttVe7YBU/7xa+dlo6rw7P5TAnLq9eQ==@kvack.org
X-Gm-Message-State: APuU4Z8WPCTelEaExIXmY8ySgFaLb9DIU3XotqCzWgDxnkg6KmCLs2yW
	jkOzRqV10U0tSGvF+yuZdnep8rleyBJ/DV18SI2iNDpPjMtgHJogJP/2CvKsaZhUaTM=
X-Gm-Gg: AZFdTZfSXwABZWXGaG+cqKpC0r0GWMTx+LKD/IJ5nx4lDPnCsh8apBOaz0zBhfpTFKy
	aFUfR6W5Ixs+HaFb6uVPqYWSb2aA9Jq3dOFrY75LPP+qavglPXCZ41seCbJGIsQtefIGWZTbbWF
	jtCItWGT9CkCMvS057N7vVY+flEjvnrvQuAR7tMHYHG8sE36KKcQpWgW5JgaqZJU5jGxzImpyts
	7SJbhwVMYpiGm09jRNpnENrU5ekMfuxvFAD9MfOJsbvDq4j9twmkOS/16+b4H5SMagoBbkSqT5n
	oMqKjT23YozdEL8ccnR8/2SGUsSVHv74+WgAoUINX12dImwQ3BV5g7Co0uFRHa+ud2CGWfxWNKt
	da1GT3KGNlP+swyLA3vryxDpDgayuxbH7berYzks7UdTM+P7lBZHKPocosns8diyqTh8cHyZBAC
	5BP/ElAYt0JZsRXVWUkSER1oMbMOF+/u9fdds9MJEPv7YvnANGvt6RlVDoTM3COfpDM7eGMgga2
	FIym56MGrqjO5AyY5/YGyVyBtazSC2iiqmXLdyHMD4vEaOniPDyjvcflE3+qnhdY4xHX8b25Qvd
	kZral3tt0hniFYFBtvevVcc7RsdqXXne1+MKhQH5nJPhIx4aA4pc2Z/il/QK4ql5PayavpNZZUx
	+HWAD2aWtttSsRGPGihcVm8zdU5QoQ7Vxlo/Ji91h+OfHwKQS92xdbcCG2oZLSbQhZf4A9PGnAA
	VCbl6cfUAQkodjcl1YA2KpHs49M5nFBtXl8K6Kanh1i++3XFFZJYro2NNPG4zBxusHogDoHPu86
	Ib7dWDBCNVPIFrFkv3Z
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 322A6100004
X-Stat-Signature: f4bt7cj5sj8bkkn9umm711pzasr8kdgd
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796871435-483908
X-HE-Meta: U2FsdGVkX18RSyLXysxW31xpNfS6tUXm8GQZDZtdBj0suNtrAoFxOltipbw28FJON29gIFV+vBa91ASQgMp7uSiY9d8q789/UxutPva0X8IzlTF5t+G/fnXb+g6y4jZ3TJ4UISHiFfBQljr6GJiAE+zwhZ6o+fpYD+SceQqkmfXu+RjXEaOHyjCFvGsbc+7/Kq4POc8ZDF7YkEIPA3myJxH+NW6b+xMClw6VsZPeYq3ZD5EKvoKdrjTkrht5+g8oXhyaT7UbaaLS5DJRUNY8wTnHjWhZbtOKQ+uZK2hED6hSg8Ja7xpSb3EeMk3KO3TsiXeKOymNAJQelnOwKaQUdsUy+3fxUmXCUmDmdrRKbyIMe5xDv+CycG3mQV5BDlJZ2DxeBMbeHoeUJKzeWNsc3wXWKLiKEiZZP91/WjHZBlVkwx8eiuluxtAvHoNHkadRJ0LFl5bW9V1QflcbUqc9RmLxl7KPAr4hm36DbkuyPQnWl4Xn5zLfI3Rb2FDe6zX0cCriCazsTZx4cCRUOwrwkzpMTJ+y9WBT47//5Rl1s//i/sL0VFA1/tb174Y0N/8f+Je3BvtQG7mB1XZEWaJSWR5jnPLqdYSm/5fl/oVWTcxj+i7WJTvYXJItmue8k0JaYFHe4uedAmtaGL5E+bXVX7z8SKkBuaqdpVOsAkHUWom32UszSgKQ+eka83kW3hkR/ShAJ8DbWR79xT28kH98SZWOF2dCoR0douCb2J+CvQ+61YZnxK8f9YJuNOQVlfd7PzU6zrZjYlW/PPxigiS+cjgy55EnbORFBJxKmI8c4tZ1ds0TIrWD+QNSuX1Tfvf5VKfe0KssZFUl4gXcFwynS1lPAoAyOlndU+z2E+41A4SaqKpOgRtG2r62qdsiGcBqBqDZLEMHOJGbgmRS7sHtX+8r9q4q5Ii3LuoEQpVKBIc9h3RkPmCcZGFL+vtQODaq6QDA19UNLyAG/fJCyTj
 A4BNbHht
 QmxCKhsfjqANURRycXO+WkE8oJajKONAvP0p/mE5g0R1Z0qCIOFckGqrac10qPNjL7T21ybHLry/mW2fYSvNg4as6S4WxXSrrPuBMr3WYNACekAdzySVK5jwmvyBnxmkGq73lniAUH/YJkKeGGqeck1ls2obJbbrdAsy/io1inJfYWSpP43WvdiWy8KIWrHmeXJr8r5ebKDvoHF9vb8xiqncDcjvkzgNXawuoUhJMEUkat7wNJt0OLFg/WURWXH73SgzSDq6HKibHVMMg7noScph0nvWJ06cgngjmcmZhZph/b3AJr+9AxIQPGEPSzgXNKuR7AzrWWEy4sQyfuiAe4JRYzEU1xXrsLyUbJKzLvs2UmA4CuLXyX8OleCbY7kfZ//ZMN6W81mRRQm9rlAuJ4pMsD8K5jnn9j+qSZX5nJnInSsAghj/9t1H5wR0M3rXSO2G18fEJkq+MoDhrcgiRoHCxOQIyjZVfyilG/kv9vXvMJyS+sW5YJCUDlLMDQgbTptcMqGij5q3TqcqZENufGcuN2MmKtLfDjMRtkDMFiJhJfRs5XXZwFsrgcewcVZxHQ8+P2NflZg22lsjQ/OIQZYL4E3/C0EeGkpOSHCgU5m/kEQQGpckjtsOqYbZPOnTdIVTL7IumAI3dqwqiidi81eYHBjEXCENRWEG68NoB8uZb2qs2aKygu5l1upjQyar1huA5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P

