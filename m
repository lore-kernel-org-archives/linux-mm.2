Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC334606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=akdDepix
Received: by kanga.kvack.org (Postfix)
	id 02B686B00EF; Thu,  3 Dec 2026 13:04:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 002BE6B05B2; Thu,  3 Dec 2026 13:04:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E82EE6B05B3; Thu,  3 Dec 2026 13:04:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5E6C86B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:04:57 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 73634140822
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:04:56 +0000 (UTC)
X-FDA: 85503447792.02.06583A9
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by imf27.hostedemail.com (Postfix) with ESMTP id 84F0D4001B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:04:54 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=akdDepix;
	spf=pass (imf27.hostedemail.com: domain of 3RK8RawkKCEk4l25y3ls5rzzrwp.nzxwty58-xxv6lnv.z2r@flex--tarunsahu.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3RK8RawkKCEk4l25y3ls5rzzrwp.nzxwty58-xxv6lnv.z2r@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321094;
	b=FPiHslGeh6nzIXB74Lo0GOiKS0QyZofrXW390eyTi/E41Alec3toaLiqlvn+JwV7i/3p/h
	4z29jOg0/bk8nbYuTJePpRfhWQD90BCEnyV2yPtIdRWuqaIoE3edQwvO+hcZcZbHmva3y3
	Qz5/BwYwlU+rQyhw2Lb68e0EycViuJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321094;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Em/A3cOEbb7Raa99DcGjeG50TBIFBQ0maLFOWAAdYTU=;
	b=e0w37Bl3PbhlgP1LZj6PS6/YDt/wJiZTERsADVdGTh6mYke8sLiUScGnXPs3auSWKMa4Kt
	hO1qjqWbQoK5Iu7M9kJjudGxb7bBHXRemI+f4E9atryzuyHiEP7JPMSZxdfDxYSbx2WV8D
	eTVbcfwSbWuAPyCwpkVi69zIbzfpsVk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=akdDepix;
	spf=pass (imf27.hostedemail.com: domain of 3RK8RawkKCEk4l25y3ls5rzzrwp.nzxwty58-xxv6lnv.z2r@flex--tarunsahu.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3RK8RawkKCEk4l25y3ls5rzzrwp.nzxwty58-xxv6lnv.z2r@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c504bdea834so9317866b.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 10:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796321093; x=1796925893; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Em/A3cOEbb7Raa99DcGjeG50TBIFBQ0maLFOWAAdYTU=;
        b=akdDepixWMTdkwvfQeTNheWQ4AszTdb7WbIIsWkYniTvNZDH3ts6qJu1Qnipj5QlK+
         6Tm+5ezEE9vWJO9ec5jqSSjFyqWidqSN1WNwOfdMABJD7m1Xe02L8sKkd1s81aBMNdo5
         WKKBg8DOXINu0kBDij9OqeyttcIQyGBwVrvVLDGp/TxtycL38dkmRoBt3c5yEdr6Gkgd
         SgVpti/GFx3j7aOtK7LLo1lzVSpWAwbACGmYL4tGK6FWvssVHLzyY9RUKpS4F2T8/AHO
         8f6bHXrqptFDbGMKSvNMGZpI/Ry4iiTiYCXb/+TMwLlaTO1YV0zmjeKJI8xWYC7QXbTN
         S2Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321093; x=1796925893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Em/A3cOEbb7Raa99DcGjeG50TBIFBQ0maLFOWAAdYTU=;
        b=pMrijGmHFxZNpckPHJNyD78YW0G36Oz/YTZQyjBRZ4tLF25GAm23+P6YXHdohR3xG/
         Eb16+Z9EBsRlsSb+do2tEslR5pU8fJO/YwbIGMnbIbNISi60cRLxtsQZVbNs8v++35CZ
         e5NEDyGZSj/GqvERZLFBkF2uuiXsNcS4dLdWgw2QxlMKdJOtpXXDXzRExU49/Ntd7Vg1
         4ORWkyyEaaIFEXh+nxFOvYWWe4NX4BsvUr4jlh00ufXfy9XtNX2zD+FESpSp8CH81e22
         U1Vhmx5LDRcPRL6nL5KgDttyuq0MdVXWCDRffb8D/xiVvt8/wWQYdwMTNlYoMlOmyz1j
         /TUw==
X-Forwarded-Encrypted: i=1; AL+hErEbiNHJ8bLXvVpUeduTBhv0JlADdSb5lSSTCUAfpjO2aq6dAx4SdK2zigrB3yHlbeZr+bL4Jr1YtQ==@kvack.org
X-Gm-Message-State: APuU4Z/qSbzQrP9u2PTJ0bpu6c8JR+yJoHzAo0peFdQM3W/rGtyc9/uj
	220ieyN3Zx7uEFbGQN2o+ym08RhRWPlH067S6OADLbLy/wgaxNGfBkZSLmrozHBCwc4jJwJ7iW0
	n9MXzYYXrj0bch3K0dw==
X-Received: from edcf8-n1.prod.google.com ([2002:a05:6402:c888:10b0:6bb:f77e:4636])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:42c8:b0:6ba:9b7c:d897 with SMTP id 4fb4d7f45d1cf-6ba9b7ce6c6mr26663966a12.33.1796321092356;
 Thu, 03 Dec 2026 10:04:52 -0800 (PST)
Date: Thu, 03 Dec 2026 18:04:51 +0000
In-Reply-To: <axB_E-nx98Y57s8q@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com> <axB_E-nx98Y57s8q@chrisdown.name>
Message-ID: <9huzcxrinsu4.fsf@tarunix.c.googlers.com>
Subject: Re: KHO bootmem without pre-reservation (was: Re: [Hypervisor Live
 Update] Notes from November 16, 2026)
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>, Samiullah Khawaja <skhawaja@google.com>, 
	Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>, 
	Anthony Yznaga <anthony.yznaga@oracle.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	David Hildenbrand <david@kernel.org>, David Matlack <dmatlack@google.com>, 
	"Heyne, Maximillian" <mheyne@amazon.de>, James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>, Praveen Kumar <kpraveen.lkml@gmail.com>, 
	Sagi Shahar <sagis@google.com>, Vipin Sharma <vipinsh@google.com>, 
	Vishal Annapurve <vannapurve@google.com>, "Woodhouse, David" <dwmw@amazon.co.uk>, 
	Luca Boccassi <luca.boccassi@gmail.com>, Jork Loeser <jloeser@linux.microsoft.com>, 
	Chenghao Duan <duanchenghao@kylinos.cn>, Zhu Yanjun <yanjun.zhu@linux.dev>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: jtfb86y6qn3yhwigpejn8q5uptynfker
X-Rspamd-Queue-Id: 84F0D4001B
X-Rspam-User:
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796321094-225590
X-HE-Meta: U2FsdGVkX18Gq/pluBjtJTixTM9CGoY5uKA7f5d7CWT5O/x3wwR9GhHZVbb9VQgZQZE4Gp6mGz+G2miCywuC2Q8nJ9UOQOYZsrqG4OD/dX2XKrC6BD3MYm/NRk7006LgkpZ8gdVctvnFokYik58avVbZ1eOeuG60KX316QPLdJLVLgWyz10oNt1YSo6c8v0gemfOsWxK4rul/DRkcibGdNrLd2Sz1BHgiKVrvyzVyaYS++DA7liHlWTxEqBMhDMmDWGQUYuU04lHk/nh0fVOhIqhzzzudeWPvp8IQd7Wbnog1DSz9L1mMftmRJqalILqF6Y0iumL659jhaIox8RlXsYc60BvNo+rbQy9csyfQ7IVs4xA6IzrFj8LHMz61y3Kza0LXCmGXuP0Lbwdd/rDyH5BeR678Kx+VpYh5LquYdiES9YQ5ICkYWfX2hQZFSFEoC8GUbSpHCplcX3E2V8G7iQZOya7s0GLPrnitao8DW6MMwmB9vgzsFfMROL30clydAIxu7G1whJIZZn/J/CDn/ssQpSXYfojbZSwm5nkQeJKqC6Ex09lEzdhwG5RsDyVhH5OsyMql+Xt/FYqvLwxHsBFzw0NTbF461V7Dq5B8Ak6JFH6QPPy/O43FeAd1RIBZVxHvy0C9FyiSGx5EZsIq2JREYMB4pm9+V/MENrqVUVZATCafweie53Owm/XTg+ohLV2rSQkGk84CayUCGkA923KubrPyE2PIugGr+C9sagthetnNBq5FnYz4QfZrIHv5tXOEqv74zWKYfQAOiHf7BRvk/XnZUxtqW0hO6owFSaQ0pif1AA1/HkvPgHSUtm+x4WRFC+TPfLBxNrNdmtYfFY+9//vQ2SjgNQjZnNEbMyCmIZE9aebe2C4Nq7i+EOZk3nbQaXlKC6gDsRKiERpg03XSDmJADOJZ00Np3bA8oREk+Fm6u0NLlOSXIx4cl/1CUCYBYp6JFpodFDTBik
 P8RjdBXz
 jgUooBS4JE5grsjnnks4OU8WmxQWXXSCPeVoT+fhV1T7Zm4DsSZ1xlT39iC1WSSgdPDN4ZRSp50+nlH9gRfKDZSs2v78NXJUTytUiJtda/7NRgJf7QLm3Sn6/VqbOktHzdTGojtXfEikHa0CLRi5c+FvNDwmCF8B/Pc79UWwXCF6bSRRJq6gfTIvDhhHgcZxlIQC1jHEcljyUEHkt9PBlo4frce6z5FroAzmZADwKOhztt6i3BUf3TflJ64Ye07EOS4WbGmVy/bZJs9vSWhAiJi7VsXEHbwq31Ewc3n6qhOQF82AjMKKVidZwVgafkuSOodrYDRmUXIVB3IpzHmq3DWwSnpVlWTaeZMxx3jmxlNWjQnz0Vlbg0nJNCPDkVYIe5hoy64EfgaCyJ/d9l+4ErPHE1Mzaoq+Z5dyUaZpDgA9g9v5uSURSJn9HFbz0saQnlHx1cI+BPjkdeL4dDApKhlURLzbxlZHFnq+T3uyBQxCS+aLm+TRBTRp4va/X+zSjiAE4fJxJ5OBmCB5zHBig4iOLR3/J9TZxjN6LD4mz4EoQ+0kTsFEUapaJIwHivOR30Q4BNh3o2PyTawtoi/MjO5t2HRD9V0p+HNEs9cF7wCABTQ+QNUXxrzKjBFTwTy9CVVjkFygWPpjm3ABtEF7uHUxbS42CPGiuS3jUmharpy3unRC0EVX2PjqPOKCV+8W+rQdAt960CCJh9EX5/arJ8FngHIqut+vyyB/8o1zOMD/l+HhMGnzoqqZfpwIXllk2lGIhJfD0BPu9I0GEspRK6clsF2R5GX66NeHmK+t4AB3F2jF7PxYEsj02rCSbtlY4lywk1l3ZgDVNO9xXK68Cddmj9IWhpXMc8ZFDY5eie6HwRkmQ0115iZ0Qp76PHlWyxqbOYHLc+AE/XDnu/EPB7O2sYf1UuPi2OAO+OFUXUSHOyFBhTYw5a0rDsWZIlpdfZM6AfutCzhOCQ3pIWEYEl1vDrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chris Down <chris@chrisdown.name> writes:

> Hi Samiullah, Pratyush, Tarun,
>
> At Meta, the size of the bootmem reservation is currently the main thing
> stopping us from enabling KHO more widely, so I'd like to spend some time
> on reducing it. Before I start, I want to make sure that I don't duplicate
> or get in the way of what's already planned or in motion.
>
> Here is my understanding of the situation as it is right now. Please let me
> know if I have anything muddled!
>
> - On 21 Sep [0] there was discussion about dropping the pre-reserved
>   areas and relying on dynamically extended bootmem instead, perhaps with
>   a small bootstrap region. Samiullah wrote up the initial ideas.
> - On 19 Oct [1] there was discussion about the report about CMA pinning,
>   and Tarun's work with David on migrating movable pages into CMA.

I am not sure if CMA migration work will solve the problems with KHO
having large CMA size, but certainly it will improve how kernel manage
memory. I have posted a discussion thread here [1]. I would be keen to
know what problems specificaly you are seeing that stops the KHO from
enabling.

[1]: https://lore.kernel.org/all/9huzfqwent4i.fsf@tarunix.c.googlers.com/


> - Mike's sizing fixes are now in the liveupdate tree, and the notes in
>   this thread say that the bootmem layout is still expected to change.
>
> I have a few questions:
>
> 1. Samiullah, is the design doc public, or could you share it? I couldn't
>    find a link to it on the list. I also saw there's a mention of a Google
>    Doc attached to the calendar invite, but I didn't find a link to that,
>    only to the Meet link itself.
>
> 2. Is anyone working on an implementation at the moment? If not, I'm
>    happy to take this on.
>
> 3. Is the main open problem still how to guarantee that the next kernel
>    can boot when the preserved memory is badly fragmented, or has the
>    thinking moved on since LPC?
>
> 4. Would smaller reductions to the current scheme be welcome in the
>    meantime? I haven't measured anything yet, so please tell me if I'm
>    missing something. :-)
>
> Either way, I can measure on top of Mike's fixes and test with our
> workloads, and I'm glad to pick up whichever pieces are useful.
>
> I'd also like to propose that as a topic for the next call if that sounds
> good? Is that scheduled yet, by the way?
>
> Thanks,
>
> Chris
>
> [0]: https://lore.kernel.org/r/20260925143000.2729890-1-pasha.tatashin@soleen.com
> [1]: https://lore.kernel.org/r/20261025143601.2564170-1-pasha.tatashin@soleen.com

