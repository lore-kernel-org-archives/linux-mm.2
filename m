Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3075606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nw03/K8C
Received: by kanga.kvack.org (Postfix)
	id 976D56B05E6; Wed,  2 Dec 2026 15:22:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 94E0C6B05F3; Wed,  2 Dec 2026 15:22:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 863E66B0620; Wed,  2 Dec 2026 15:22:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5BE6A6B05E6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:22:52 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C92CA803AA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:51 +0000 (UTC)
X-FDA: 85500166542.11.7523BCB
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9DF7AA0012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:49 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="nw03/K8C";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf15.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796242970;
	b=b0GL3PB6uofQ90GMfdpGjyBy0WxcWbg2XhI3GJuXs14nsglCgFAHjaLmYK0FoOJ2JoTrO2
	HIAUZ0HWs0SP0IXF/iKU/mWXnjvxsrS8v2JTyx+LahV3bt7LSFZ3+PvMIk8VahLzHpgqn7
	4rG8iMp5Y0u7nHRAS1QBpjA26ORSlD4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796242970;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xcn5s1qakx7bAPK5iBqV7PIT5mKBsn1YdF24uG56rZg=;
	b=CZSC+AZDryMQE9570kbmgimqxBtY5f+0vvWULrQ3UH597KjYJnmGL1K/OPid+6C1LqyzIb
	F2fTF/OxjHSMIrdqtgRjvsMgziMSVlM+Yl/XNQGX6CxpIzI8MFIoHhw3gYbm4R7RQzxeKF
	7vtVFgQOw+tiNf55g0qwlrZOag3g2yw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="nw03/K8C";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf15.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BDC2C2F;
	Wed,  2 Dec 2026 12:22:45 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 718103F86F;
	Wed,  2 Dec 2026 12:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796242968; bh=+uHBjbc0cop4cYLYmMr63ecfRk6+fylRBJ4Xljr9vLY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=nw03/K8CbCXziiSQHX28PePjo2NS/0ri94xIe5EOu9Q+LvZagSDvx4An7aVDRpGE8
	 I+WQs9IMRVeyRfayNSK9AUaUiNSS6/02OxfEhbvUcblw3MXq6Q4rJFe5pytRFjeeZO
	 l9gVXNe3IwlikG6NxcFnFQDoh5KBJdhUUEvW0E/g=
Date: Wed, 2 Dec 2026 20:22:38 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org,
	kvm@vger.kernel.org, Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
Message-ID: <axB-DjG2GwoEVnuW@e129823.arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
X-Stat-Signature: o3tptkahbzc9xux5soy1m8owxe1isfn8
X-Rspamd-Queue-Id: 9DF7AA0012
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796242969-980326
X-HE-Meta: U2FsdGVkX1/5+5UlYLOnf+C0K2EcXX1pyEGONXlzTcvy9IJRepmAFdcWADxwdd8B1P9e8I7SkhT3qjK1Krsprxyv6ps87iPwgpbXO1wzT9Czp4V7LHH7dXSHQKixruhlOzb7NANVeLi51xLBVWazWEjA0hCxulw+1tyYhaEiw18qOQjZAasQ6/nlvFlbmuyvsF7NBU6uH2N73kfMWNia4zvk3O74vOX7R3GGNWOsriZABgYnwSyBQqWcTBFbeS9eRGEF5iZnHoHEoHLXuFdi2ddYSlN4wXhjZwP2xBmDMu5BkhxOiEib0mZ1cmb8rCgrRDKINEJSJsFFaPSfx9nPodyolS5f/fqLxIXh4VfW/L9S2ygBmcGesZj6pA34ALdjqUMzlS8z6lBi2F2LslHRojnArnEY8XzMV+6r0hW29t9NbRav5KJPe1HQJ7LlfLshIvjTkukO0K7KZCpyF+G9vHnGYZrDvT40w+PdGMzWX/lEFQerO0MFoE5+GwuSlyWQ3KSofN0t/sgAhJMmiSrplux0gJWTVahuoQXPSfGSlLdS7xaggZp6uSD1UwbYW6MpTMfqXA/3Y71ij1atK5pQdGwsTopHFlwI0/5HTZ05FhVxEuSx7vuL7YWli9IAJAb0pGB7N+cBDkre6ltczSzVfG5cWs8RzNnJx+zlnhKKr2vVvJm8vwaY/HvS44F3mQjMQanzmElXX8fgOi5sbrY49uEtWP3htZPv3GnFLWVCO3/xNjxq+OdVZLiCGA2cdPU9oG1aytZAdpnz2Awt4IF/L9d+8K3rpZf3ocrr5ZW+dCndl5UmIl/otapQjPCqeJwz+MDGTd+cDi5valN5ccg/nJrmdFPms8D++5bIdbaWcW2iDi3G+BDFARpq9HRXWdTwAK1A7yLZ3/UY1aBB1VMkUg4nmasJv9VoQGKop+uHe2hvZOrnVAthrcGJI1AQF2c5WxWiqdRSVTJYJWao/PC
 eCGpSdyu
 sXBBY/aDFWhzg9ALGLZnj1+J1bU96J8q54u5ThrP5/q1jCwL9TND68Ecv3ZUASbwPHDafAT2hKGUpjVMff+9tk32enUp6CnI4AZcMjxskJJER8cBWiNJ3IV0ncWORjbPAcBkNmgUVe+5u+0vpn9SpZNEHk+LHa58wUBRDdmxSMUd1zNlL0kYUfTkcrQr73QhNthmH//kpqluEHpRqd5vb9CfdtSpN6NkOfZLbkuxQFjZCeAzD/w/6u0mjHJfUutzAa2cZxGmiSfN9eeRNmaDDvO16oWVA2vUh/SDLSblNsGetzoAYFjPENgJ+KtHI4Z5EwEkDtO5QFGJtQIlDhAvSLhJzSHzlrhoFXw2SOnTL0ENg0+x9IQ09OyDj7Wz4Z2AiN2QJtmlPsO/w25ZuTZgxMYs5j3pL/+kt+77lX0oqgqUDGqa41T0TRkAMNcUzZhQY+MxoaPsma0YhaKHoAH7g4ePc4jMwWjo7LuW+da77Avws8qs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[...]
 
> This will stop populate_pmd() from crashing. But it still leaves a chunk
> of the mapping empty. The logical error here is that this if() assumes a
> <1GB area needs to be mapped. With no 1GB pages, it can be >1GB and
> needs to be a loop, not an if().
> 
> I think populate_pmd() probably also needs some better sanity checking.

And in case of popualte_pmd(), I think it doesn't need to be changed
since, populate_pgd() wouldn't be called for x86_32 where PGTABLE_LEVEL
is 2.


-- 
Sincerely,
Yeoreum Yun

