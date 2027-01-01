Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 723E3606A683
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 05:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WIABz6dL
Received: by kanga.kvack.org (Postfix)
	id 8C5886B05B4; Fri,  1 Jan 2027 00:56:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89BE26B05B5; Fri,  1 Jan 2027 00:56:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78B476B05B6; Fri,  1 Jan 2027 00:56:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4B34C6B05B4
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 00:56:10 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C25691A0BA8
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 05:56:09 +0000 (UTC)
X-FDA: 85606846458.18.44D881A
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf15.hostedemail.com (Postfix) with ESMTP id D6223A0007
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 05:56:07 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=WIABz6dL;
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798782968;
	b=dNBZ+7jPuLQd6CUlgFl5qI2N5BMU/gai3eO9gnI0kX+5OiGiStV7rNIwHqfnolQgIBVEMQ
	awVUco1gA/eIkNA9owAK7dY+Us0P3f9zh7X/3EsvQS+HhezNPZHCqKDFhVWiNBbwPpGA4S
	51qA0Xvjg5pX0S1thnPg9/JhwWF2uUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798782968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
	b=rGrSAq/VN81zTlRQmyckTik5MIgt9vQA7RKiunLpDH4bJCcxIZ5rOzAcf4DmqShEsMT1l2
	T0pHrQttXjIuSUbnU/17++Uc9R8k8boRs8l9ank7gFRK44yn/uCIRQxbXYuEWjc5DrZWJO
	l+w5Lg2dD4q+rWgZ5lXvr701rLYZWxE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=WIABz6dL;
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so43902945e9.1
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 21:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782966; x=1799387766; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=WIABz6dLNAFJD61ZNTDF3k2T16AkO8HnXXmq5kGq0o6VbVJsiHObnljNECL5IEwuEr
         Y1ag8GoqlzsKg2Jr5Rw5/4MEVCA8rdOLgSgdVNbkM6OOpT18oPuCsxqX/eUiJaFU+ShC
         ISNpvOPKfFYRVyobr/dBRkPEiYRI+W8FTpDtk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782966; x=1799387766;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=l7s9VFhFX6mxvryPzvdpWcrpMng3eiiQ7EgD17OhsK8JQk2PiFw4odw/pLqF+42pFL
         KcQC0Kp4i0fjhjYxqB1HIByGUL/u03jDGIoryT4E72IryxA/gUpT2tTMk5ggyCc7NCy3
         xrcJiFqDzWCZYiPE3dXMCLxfTNSe0/cx//68QwMcDXoHR1ZFPBg2FKrGroR0g9h77lhC
         YNGQL1jqZFt7xFE380Iu+nR59hboFlDHgeouFZn7IHeb7t88zUvQ+aNSo5SZw+6nBJBU
         a/sbBUVR4GVre0TTlWKYKuq5/BU/pvAWdzOzfeoOw0bZZ+EuNGMn9b0fbjwXMWz51Hkt
         whdw==
X-Forwarded-Encrypted: i=1; AL+hErFSoPh5yJTNH0WUZ45f5XLt3T+6rAVvelTSJROilCjaKUdb6agkxaExC22Lv7jMkzDxJeAsz29tlw==@kvack.org
X-Gm-Message-State: AB4q+uGjg4ZsLeCpmIFmizr8GqdwvYAwb1BQNuz5AC6NPTveeUXvUesa
	Pzpt6CnI8FuXdHBrVadwYMCeVp0ozh5lqWiaQtxCf9I3MIyPWfrNQ7VH4mhGpBpRG5I=
X-Gm-Gg: AZFdTZfpCgNCsA+91JUvezkfUpZ3cmMnx60Yj5KTnboOsA9lxwsRMjkO9SHH9eZIwnX
	FvGm80UZJ96su7TwQTU9z4Lkl5YYGygp5TL/T4iXnqNl4jJmSDQNlZUKk+b7AUiKobaAte5+7m4
	0i56OqACrka6iHOFFgK5bEqlwc7r6lAg5D62A3fU22gCuqrVZS/Uw+PtACpKdXXlXoB6qxYzUhA
	/BKKHja8PdnuXccioWclSGXp5tKQEbnIx9K1MYxNr2RpC5Rs77cX4XqpZkpbYujsb2s3kc5RqLg
	pNGNKAa7X9oDFq0AtZyhU1W+pTpAWgsun7JqP3es+EGcvvcUVgQXhZI5hzGIjS2TgBFIz67UpW3
	n59ueqJrw1WaUi48x2tzIXtG3zjJeW/b6HXpFU9drmv3qqwL8SVArLcu8CQlSrrnXQaqCs/6oGJ
	xWCFIiqO04IlDy+lllgDZQD3CuO6CbapMzviunXtM0gwCRmRrrYFL0b2tOOOQWk/m6/Jw0r1N1m
	M9HFLTzL0X4O1pfNMUsWljxiWfKQOfRymE544BDsDOzysZkMjGgcoDsGQVgI+EUNmbxGNtwxPVP
	tYPddAcVMWj4MzQBMB3sbBTzKUPc90h4No2yb5oaKtujJVMJvhiocbuzOrfoqeAr82byxJwomLR
	TCMMT4oFiYVcH5DsFNGwO4OIWDD2VhAIymxORinTMPJKMdy3jFNAO40wZPMBRtKmPDamtea6dov
	H1Q1TRX2+JNzFmALAePd8ry5R2/eQyNh+H8fqT1hcnDAIpiFQ3cCA6KqVwaC19WGhXVcev31qt8
	1IZTuO9Nqg=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr476461475e9.11.1798782966627;
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm736501655e9.2.2026.12.31.21.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:54 +0000
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_6tdYxOyTBCbz@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D6223A0007
X-Rspam-User:
X-Stat-Signature: 5teixcep74o93kxe6647txhxoe5wfjao
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798782967-306501
X-HE-Meta: U2FsdGVkX18cGW2SP44KrK+efSFWM81llvWQXlIne1D2sMDzrbfGqu3Ds2T5lSzwou/ZDlBH54+7Y5sLqznXd0jr5HI6e3uaVIWc+nLSoD0w3TJdSOS8RHaIk6ow9fl5i9wJxkkp4FfcAnAIlv5KOZXKeoNdtEVL1/dCumSnryCCRNTQZ5Bs7LjVyI/gu9VpMOyB2SutkzTHhmIsF5RXhlVR0cAJR1lZJfcR2I/qYiuP35xYwOuy8lFaWaCAU/Qa41wnhTUoM6GcueD0sQWBr7gs+up3WkKU3x7hpmhBeMQ3nnDaylRrvGfK6dSwb/nmn0ce2WVV6NKHbCfn5Eeny8Bv3lZxgWVAEWz3o/o2Psre0EbULvFu949Zu/D+bYIDL8OaRWiNk9FuPitn/0JnZqKegPQ4Jkqh1lLQgRkN1eHWhZQnSIMTJm3LbBLOWJtMxVsXXSIF27/3EBnizw+4uMDRZOIeRrERrnnsYGowS6j9nS50aRZZV9VhiRNPIvXxoEoSr0AfWd1A4e1rvgtQKZNohKFX9mbUjcORzjJgAoEHQdJI+12MhWlLl3XCi+UpYI03qiuFtUobGjekLWLLzEAe2FvRqgsjMC7W0AWB8kOGHi7MCYnx4dmcD9bUYXwDHp12VqCCHIwpcfnRerPZyqUc1+xjgUXJHnDwZx8lWIj45kgj+DmJryP1KZKyA/a58FFSsvbEcRH5g+Ec38ktPca42OCH41BqDeZwvkuwiu8LzeFZE8QyNT4xBKfRG1SinxriMvd7Evxmx5XaIiT/0UfkJ3GD06+NkAIJdkVp70BqnV2ENtvwjSLbiynaVZQWgPjZg+DnuQ5JBXsFVIl49Nt6YhqOoivZf2tfJsPrwhz07YeGLYOwT1zibLSsBvVzoI/MCC3/u9wFUCTMePktEa+1ZTTX9MR8apn+uGp+9AjUhTFN93860Q57nSei7vVciwxYPFh+tL6pjJ0YVUB
 rEBer3e1
 WhyCo/PbvY4d0ZASFC2i1V3nuMYOgUeR0Yp4ksp0FIwmEMCHv/BHxf+eKy4Fj3I3XVkvmm51lmLHzr7DRImGwaQ/1qCTBDbmDiJETuTOSvTUanDw5UT0JKBg2c1IhWVTrqnyJnxFoQ/ShNJH9hu9O7AbMRmteGpiYSPXWT1GAnlKQG10PkkBPfV7qYtLexBZ8Su24rrS8PJ6BgsiIqnoVVvJJ9NMGD4zceJb7qWY6VTVMTHK7foLMXvHYFCqmZqtcOh9gEJAezHOEPbgAjGgIKCIHkcf/nwpjdQB+2ha+aaRPLf8a9ZJ2WT13Btdawct3+QfWbGbwmbOnI2slX+av303GYrPH3zTaSMjF5GWsITL0I9sHv9IqkcU3XOzlLqHUFtNzwnh2yx4DWYo/FDOtFywGaJz8fv08Tvx3JNTTVeTXWeFZqEXrKojq6QpaOk5u8JAF3DrjGn6wHDB8WwknQHwvaV69NG5jXDQdFcNGQm1QZL0eGQYG4JsGYYYeG/aZH9o1MSwPpXxm/XKoiVzj24v8T5SDLXlwC2h0jVKkWGuAuf7KtXuDVDJ1oEdXUyco0ndTxNrUy611qDMgd8HZ/yKLx2PzutFF3m5UQUBZytuEhpV2jrq8cvkUXHeIIOsoSioBC/sUue/qx50ahNOHijRS1hb+UGFXmci+z5nOzWj7/j2EX48uQB+aAzybM6PS/nnDK7GnWVHrSRiCFrsJmGj+eQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Mukesh Pilaniya writes:
>__malformed__, so a truncated reg or a kexec from an older kernel that
>used linux,kho-scratch leaves the handover silently as none

Agreed on the malformed case, I'll fix that in v5. A kexec from v7.3 should
already read "failed" with v4 though, since it does pass linux,kho-fdt, no?

(I also just replied to Pasha about this in some more detail.)

Thanks for reviewing the series, and happy new year!

Chris

