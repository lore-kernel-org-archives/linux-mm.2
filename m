Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C48B6606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=aUnNYi/k
Received: by kanga.kvack.org (Postfix)
	id D46836B05B3; Thu,  3 Dec 2026 10:40:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF6CB6B05B6; Thu,  3 Dec 2026 10:40:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBF1E6B05B7; Thu,  3 Dec 2026 10:40:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8C9BF6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:40:16 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 20D53C074D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:40:16 +0000 (UTC)
X-FDA: 85503083232.29.9850BDA
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	by imf16.hostedemail.com (Postfix) with ESMTP id 30068180011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:40:14 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b="aUnNYi/k";
	spf=pass (imf16.hostedemail.com: domain of jgg@ziepe.ca designates 74.125.82.53 as permitted sender) smtp.mailfrom=jgg@ziepe.ca;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312414;
	b=s2MWxObhA7P8fLmNEJGOOajFRnOXST1JmbvmPSGz0DzxTemICz+rVsUrr0UMexZadtiNeD
	b4ASfjndhqq6T/WbcP8Rngvkw8TMBg/JGLZUTiwvZ7vybhKzC1T3V1nlVfQcWH7GEkBe73
	j11mYjlHGn/MtrgRLkezwizBFL3Y7cQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
	b=YgiItFBBHn/0kqW1FRlX3OEkNdonAET65ONQhXQ1jNmHql1fS2af4kJk/Ly80VUgcLis/J
	B6N6a0x7C5BVPC/get1T6izKJu+x+265qsO4sJLLeO93I3NPU9YGOfP/cJb0MXIpkT3c/K
	CrdkFFnP6S+IclU5m1FMFnIvwUyE00Y=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b="aUnNYi/k";
	spf=pass (imf16.hostedemail.com: domain of jgg@ziepe.ca designates 74.125.82.53 as permitted sender) smtp.mailfrom=jgg@ziepe.ca;
	dmarc=none
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso423140c88.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312413; x=1796917213; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=aUnNYi/koEh/sEm+q/3fAdp71+BIApdqszhWO2dm+SJhS6D5Uhp0ZFBrtW3/DMXqwB
         jQ2hWKXTc2m/l5iGqV21Hr2SCThxkeyGxUKta07KjeNlY31uZmBuKyd8IOjrarOpQWXe
         wThUsfLWv9ggv2YCRBWCpu6pyHg8ObSH2CIIh43cD3qLUBPWqnW7kYLCEP3ntiivZpsx
         NjI1eBz1DhkGfnFU86kvArpsNlW4PDKoHBq7Yh50VzZRfciOfj28qKDILRDmMNdU63c9
         dzq8y8gfH44qUxSM4njNjZFZVto26I6Vrur30OsXrwW9q4HpG2YxNVE9hJ+1lXtKRwnE
         zkdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312413; x=1796917213;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=m9gDFcOa21lmIO0g+EEl8a5A4oiyxM2cHmgYj+Ty+xLlhiIJbcMF4spWam721SWt53
         F2s5niGhTS+DmzdvMIIupuz18v3W+aRsZUu19tVaDf4YhIlWV/G4cw366RsB+rL2p/jJ
         v4GOR5da7UCluYXa90Ifpblmjsop+upDpKKza3buG3b7jorALQji8bFpd+gixbrq5cl9
         fUKRskRAxzKupLSJG9lU2UAbLHVI6y+gcjcGCBUYLfgKtDe8uucxYu2ZhgLo1BNYZqiy
         8R9THq6CNLvcQDUqzAegJ33dWIEdpQ9S6qhsjxTPmRoRMZabiUPvXPE4WHetxTBkmg/Z
         v36Q==
X-Forwarded-Encrypted: i=1; AL+hErEsPxY3d7PrOzzVi8Y4+xK5NCC8TfafIpZKLRz6KtC0rZsUayMUQrlM8PY+kUvpWvLg/Xg2X4lJ7Q==@kvack.org
X-Gm-Message-State: APuU4Z+bUAg5aIS2eoBg/GkP4I2NJjyWJtdRC/WZCm+GeyR1i7YcGl5/
	fu6BDOfUBtgy4a0GgrciT9JTS/V77qjdDHroTXYidOd6HbS8Ddmk3HIRlZ8PCWcPm/I=
X-Gm-Gg: AZFdTZfDAfRbOM+qllsfFmXEBQzkS7AC5n4TkvmLVbiaUoJ8e2FSCZ1YJ6k4Axh0+sq
	XlekkULd8mUHsm/vfl1/fMEqjmBxy/BqnjhNSEv6pv8JNLr8G3azqMLFmWSOV2toLC3IFh9IKk8
	4QES+vqXPZxJBgGD6dsfhgAXpKh0YlMixfGDKVdlc919uoA3jkdF0DyVeufiJ8D8/NxypvTMCBS
	dWETnImm3PZN2aFYuC7l/vW3/tkgzFMIWM+BDF5dwZf9FnBh7MmKux/6laguxnwYCMNQZDo8wgl
	yvt3HkaKw4FcFg8QHaCwnLL89toSFlgzB46rLSFuJsKSr8iHOLnTkf3zjjCubCg0e5FVgQ6Rnnd
	m+GgPBbyvjOPVj8GnGpiwp4R38oM/8SxC2jHmyX49KHnvWn2ritzGLn27/+yO2EkAfyKAwSHVzl
	pig0AG5i3nz2pAtmoQY//1AIcJQKU4JdDggdRr26tbqN+7/v2+i/xKcTBKFx+FJ0qKDR5NenK+h
	0GHNO/sdgivTb4Ne3ZNq9kNYTGf5q+A5s92KmfN/ONpzyAXpUmlOyLthEN4t/lwMMjMjDjYSxW4
	tTU=
X-Received: by 2002:a05:701a:cc88:20b0:13e:5a50:1e17 with SMTP id a92af1059eb24-1b556823ad5mr42325146c88.3.1796312412690;
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm106608064c88.10.2026.12.03.07.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8up-00000006liy-1Iqj;
	Thu, 03 Dec 2026 11:40:11 -0400
Date: Thu, 3 Dec 2026 11:40:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261203154011.GB1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <yq5acxri2z11.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5acxri2z11.fsf@kernel.org>
X-Rspamd-Queue-Id: 30068180011
X-Rspamd-Server: rspam03
X-Stat-Signature: zrc7qg9itoq7opo7uj8f9e55zcsrb6rz
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796312414-423752
X-HE-Meta: U2FsdGVkX1/QOnG5RpHkGbZ8Nvsmuhqc1Tdo7gEWQJqFcoyABHBEzaUL+9wTVhb9x3QlkhP03CGTUipmqAAYmv69qIB+Fmlu9oIhmNpfs18hdWAxEPaz1MQvPjKt0ohYcpxppT7QhwUMslNuyN2ijZLv6QsQhViRDEY+camHaBEPFwp21WQhVmmoYtCzm/4LzXq5GQevBtwB07PyREWOMpSuumKTZT71/CHlswtDsTlcEhdVRPANZMQ/Q/lI9BqqaawCHte1z1pfxyCa/FGcr3pJBwZsZxJcNGv5V0F5TdRAvOwmZyqQrKDU5aOq0FddKQ3tn7kwF3ehlksgI7dbkK09dzkXR91tHcXodpnSmfFqj/waMwxKO5Mhu3k4q2mPF+RNJT8s9PA0WOq1UR81W5ASBWXTNF7SsoZ81KMfY/UrLnUneXPwZ25mpeaVEUd6KE8eRKIW/8gFY4D3U6B0sGN1o8rFRuCL+zmcNcBSBrhy6qCLybG+puionZIZU2UcdHeMBMsdhrBmr9B7l07HJ5js6p3j4g73c12HVwAkapVzldEuL0FfwBbPFfwYDA/gYBwZlX1bKDKfLFrZiHKmIN20fxW7WpCSO+HLIknjQ7vUe3a5TOZDITMivFtee2gCsjf6Lp0hSyeN8CgJ7kuumKb+pB4U+QdO82RuweHMqHYucafrhtgvABENu4RVWFh+DV9T2EFZShakPt2acKmuGO23mvqE/8EWSBgILVNHUvrpuElHBpqCgsvi+gYh4nBLiGLrEBznq7ZQu/kklD1L+93EShnrYSJVHRKVpx8cvGVgOij4jmnC9NOO8uCRDUjcQHZN7fL2Hbqxl8Sg+yIfRmeeV9QKOjwaZyVh6y+Neyn5kg4EsOGuxxLK9hN5+72iPPXeCMqxsLPga9lRjpLQQ/ifkzilziCUDXORPHg+68rdr9X1azwcYYDUgWPkD5dHxREbbrALHWKtMomJzDn
 2Y1oGcJt
 RU19xtrz3HlSTY9Nn1WX0cnqwGYrXHp1xdALJCtOeyWyzLDON2R1/sxP0u9DjPjonwjXgDyalNpfhnyl5oMRT6o5cQ/PBoul/5w9I9Y7ooWsiMhNyGZUdNNr5whLQFbaybFci9npc/lx9+V+lhXBSDowIHfTQA9FLzVei0lb3U9xMSqvTNWl+sJVquZnp1RywQSkznaW3vR/pyVO4CW4vC9/fXT0KAD+2pd8lyqCOIK35q01zto7ixx9PEe+EBYSEPZb7zeXfIlBcidB0VEgTy++CjClg0rpud1NG4x++Z9o/GBO2M9HrDNQrRk3vkrOmDDc/8mqMkfkSBnI0djT8ouuRqRFh6Ol594qrScdGKSGaZ8Jq7qfXXw47NETmkuODCnEbvk9Z5rXx+08dKZ1H5tG0kiy2BXvy8e1aRHTJSAk06wa5sT+5O7bRvzxRp7jSUtnf+86h2flNVVuNHSvGGrJUZg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:26:42PM +0530, Aneesh Kumar K.V wrote:

> Rather than passing an explicit alignment value through the call chain,
> I thought it was clearer to pass the DMA attribute and derive the
> required alignment where we check the CMA limit.

I think that is broadly right, but you should not be seperating the
cc_make_shared() from the allocator, if the attrs is pushed down then
the actual allocator function eventually called should be a shared
version that returns shared memory.

And then of course that ultimate allocator function will do all the
alignment adjustments internally.

That is a much better justification for passing attrs further through
the API, IMHO, because it is about calling the right kind of
*alloctor* not applying some weird alignment adjustment.

Jason

