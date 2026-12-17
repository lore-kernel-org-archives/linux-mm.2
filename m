Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C156C606A334
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtnrpAXH
Received: by kanga.kvack.org (Postfix)
	id A8CCB6B05B2; Thu, 17 Dec 2026 11:16:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A64656B05B4; Thu, 17 Dec 2026 11:16:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A0CC6B05B5; Thu, 17 Dec 2026 11:16:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7BDF96B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:16:50 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 181EC1C3874
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:16:50 +0000 (UTC)
X-FDA: 85553978580.04.B8F8A8B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 211CF40018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:16:46 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CtnrpAXH;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524207;
	b=6Cc7q9EJCWpkYjPfbHP9phJ/UYU/GB7H1pjDLhdftZ0pFGBPhPbUV1M24TZYurONKdPWVC
	98AJVtg0+HYVqu71yuu/KljwtBqk/zZfucpMtjqh+8g8SPAdnuyT3JKUZ6ZCBJ+cvPeFPw
	EqFqqXZo5ipO1WbhIdl9vzrlFQsTp1Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524207;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GYKxWLgnIT5qriFWNfChz/EtT7dyQk3dBldvo9ZLQeE=;
	b=Yl5lz8Kh4Q8vAN1mOGXw068DT4Puzb39HBcrd6vIyt2S0d+MdeZKga0iuynelgffVYjkrl
	CmhbpimOPq09hsg5rhENNMtlz5/XNz25Iy348tYjMOLCLRlTKcmoF3/5MlcECiygYyqjav
	vRQ2lJQ17cUAeJwgI7/o62VfXTef5ls=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CtnrpAXH;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F20CD62869;
	Thu, 17 Dec 2026 16:16:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03AEB1F000E4;
	Thu, 17 Dec 2026 16:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524205;
	bh=GYKxWLgnIT5qriFWNfChz/EtT7dyQk3dBldvo9ZLQeE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CtnrpAXHc8uEH7W90wW6lobWTvcMwYqKPBPmZihUWnaz6PyrpXMu/D4+AwlOTCeoy
	 lyraX6ikVPG3eMGPVWCdwqMBQrKOsu9LEn9dXwN2o25LmFiomuyap40b8KFpNXD8Ha
	 884jGZ10Bktp+kxYdL2XrQHTk3CugH3i29abV4ksoXoGQuDT8fPlB2mxCaYfp1MO6w
	 88S1ubVKpH1t8dc3k+afZfDBwOW1hWZFz+6QdsyKyaI9ZpO0O7usjEIpYv/v65ZR9Y
	 HG9lwCfAyTP+ipUbuaxUJZvMDNue5MM6l/8gWmqvX/nF7K/lifECyLKBxXaYULlidM
	 WCEdv1etQ1Png==
Date: Thu, 17 Dec 2026 16:16:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev, 
	emil@etsalapatis.com, brauner@kernel.org, jack@suse.cz, adobriyan@gmail.com, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 4/4] mm/vma: add struct vma_read_ctx for VMA lock or
 mmap_lock readers
Message-ID: <ayQK2UNk6GkEtYC0@gremlin>
References: <20261214022125.150073-1-surenb@google.com>
 <20261214022125.150073-5-surenb@google.com>
 <ax_nj1cPvx4MHd2E@gremlin>
 <CAJuCfpHqPZ=_XkEo0aovvNPHJ+MKnTL7R-rTiUze-UjrSBov3A@mail.gmail.com>
 <ayAkJw0BH3Z2ryUJ@gremlin>
 <CAJuCfpFHeGPUDwihZN5_tSDdhWogoT1arZ-AdQJK=Wh-rEkmZA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJuCfpFHeGPUDwihZN5_tSDdhWogoT1arZ-AdQJK=Wh-rEkmZA@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 211CF40018
X-Rspamd-Server: rspam03
X-Stat-Signature: g9gyiinbr8gpg49y6rr548jnzq4r631c
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797524206-296026
X-HE-Meta: U2FsdGVkX19I25R0cTr3sEH6jvgQqfMJJI86sRtkjsuRunHfw69sHhQTq/2Zw4Xd/nPeZ2zvnRpGjBQMpYwx0/Tp/jJcdqXG1hcX88nIGa00QH8WInqs849M/lVrbpli09+P4K+MQMLuuxFqn4CZ7wkeXUnfEkbJ8QrRg4tRQ121d8qS02CDiz1x/Yygc7Nuj07ml5oRreHHDeGJfU5BFHmI12B3sG9agqJ9PoL9A6JOLMDwKUanTvw0J9uFf+z0YQlji3/Pl5lxorCUPr4L8ay6OxhX8O37AOdbaFIXX33yzeGGk719942Eu5UB8M8RivL0l0kjWtS5caOIoKbFlxNyNbTSpxTtfgbx+e2G+DEKLWM8FEbROhPa11AEWemDLveVwt6Jg8gBbo3FBjZ3U1Ww92qjtxwuh8xyQz9Jdg1e0ya0NazFBPFjXBdNS+Br0st0gPTt3kn2u1yF8wesr7PxPTQqyZFDqKB6bQfpVNgU/7i0H73NtRe/PxntdgkzUqciyoUup4S0j3sag2K8CYFTKR+7cB7+JsQkswgztBdqAEdekU92cPwH7UPw1Kl+vp1RpmkGLTw+9EL22Gs0//2D8VFZMWMNxVqss86ndo5vfNl2ulV0K9YQxYqlcynWc0oLwvJ4gdmRFz7n7TVyI9rCgfr3gD/v3df/HW6+Xfx1Cx335wWZc0wWiJ/W4I4GJPMgUcIilro+2ymjVLvuxvphtJfJ7SsFe6Y6lAJUJ/aOxrbtvxRQCaI17Y4YqPCZEYqd1rUaKl1Wnxwb/rjGN4H1ElqIOJu2LobsZUcHd0wR1At3XR65TjSo04Ny1n6GQjueZzvXZyVYNuNrykbM5sTXHpcjl9qBZN99kdz+GsgaZnfSnSelv+zJ8K+00tYInjBb8TVLggLU90qU4lS74qrdA4AgSxpEHD531nY6S5KNi2Wnjmu1PvftmDbpUZ54UaujSdzPNwoESkHaIgm
 C2V8DYe3
 a2hD4jc8qVPj4pEkvcpJAqOQsoF89eHeR3kWDi1fwli4ZDlaUt1oQ0Bd0YatA5o83d2TdKJSFGQ0sXhuIl5dqOoFWFhjw5AEdEBwYpruTnfH1FrKGEcI/c1NPXBXX0jFg47IHvbdh9ECWyWJiK4reIX3Iht887D7vj9SVx6OIk9wEbfNdhLzC529Ec4CwLw+q3mA0H73JR5Pjr5E41njvARINo/2gxVqW0Kwta/CKyrqCk85xqBdB6qzLsKMTvmGevJtBjZsK2ScrvBg7gpCihACDmAeVXRHpgd+Fezcfa5aBZKQVx3GSvFuc4ojbkRhBdRsg3ABglODi9H2x3dEjwcflik640Axs2ceWUuMTMcDOgQjbP+qGBhKtFlS0pEZ7ss0v1UJcdT6zAhjYPZLEVP8zBrF6d7E9oHaH9M0AsSYBBeWUJZJfAeXqNKqb4dYPr7ZsWYV7hRSpaSL9hQL3JUFfoN9k8BBNfPleQ7l/BkzgcJ5W41FhE5pQvwa5VnvwbD9rW0DMpF7dC1PnU/ZJy1mXTF0IpipJbQ1cRZnS2xdFqctLk2di6vwefPag4g0+dRSL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:02:04AM -0800, Suren Baghdasaryan wrote:
> Hi Lorenzo,
> I looked into it and could not find a good way of reusing the APIs in
> this patchset to simplify uffd locking. They are different enought
> that it's not a drop-in replacement. I plan on deeper refactoring of
> that code but it will be a separate patchset. In the meantime I posted
> v2 of this patchset here:
> https://lore.kernel.org/all/20261217155756.3506853-1-surenb@google.com/
> Thanks,
> Suren,
>

Ack, fair enough!

--
Cheers, Lorenzo

