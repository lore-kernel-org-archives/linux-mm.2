Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99C72606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=JMt2ybXh
Received: by kanga.kvack.org (Postfix)
	id AC3F46B00EF; Mon, 14 Dec 2026 07:21:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9BA36B05B1; Mon, 14 Dec 2026 07:21:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98A976B05B2; Mon, 14 Dec 2026 07:21:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E8C8F6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:21:56 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BF22B1A0384
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:21:55 +0000 (UTC)
X-FDA: 85542500190.22.273A0EE
Received: from outbound.qs.icloud.com (qs-2003i-snip4-4.eps.apple.com [57.103.86.87])
	by imf28.hostedemail.com (Postfix) with ESMTP id 1DF99C000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:21:52 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=verdict.gg header.s=sig1 header.b=JMt2ybXh;
	spf=pass (imf28.hostedemail.com: domain of deliran@verdict.gg designates 57.103.86.87 as permitted sender) smtp.mailfrom=deliran@verdict.gg;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797250913;
	b=1CEBSnNYKo2nNJW9fZvrlWBDnt1PA3Rj7r7BSG8VtOP5JZZHr+I/3JQyces6VT8jqGhuSI
	sSk+AU9xbhh0cSXdwWR0ttTa2cRRPh4VXIJEFEZrmHGeIOR5Pjo3bMsiim+O3gjZnx7o89
	b0JE1GxaITyCdDcQjKdqbJ1ZqpYTuzU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797250913;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J90qyJvskGAN3PlZoMrTkv1ZNGXH+iK8WIgOznNwtFQ=;
	b=W/AjPnDBgsEEstJcJwv8wA/PelFtTSJRFIOMNevN5WydqDCPviyckiNz6HKK8cZhn1vn2R
	Z68Een0uR18njW7GIZ5wK9x0/NDiW8KlG9pM4HQVF4nRpqCNP9lpIMUEJ1F+9poFoEMZCi
	X/0Z2E6NzinPIglYntcAViq3hp7JFxg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=verdict.gg header.s=sig1 header.b=JMt2ybXh;
	spf=pass (imf28.hostedemail.com: domain of deliran@verdict.gg designates 57.103.86.87 as permitted sender) smtp.mailfrom=deliran@verdict.gg;
	dmarc=none
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-5 (Postfix) with ESMTPS id 14D993005DAC;
	Mon, 14 Dec 2026 12:21:50 +0000 (UTC)
X-ICL-RepId: 01a27480-89f7-70c0-8959-c39e9e7e0b0a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1797250912; x=1828786912; bh=J90qyJvskGAN3PlZoMrTkv1ZNGXH+iK8WIgOznNwtFQ=; h=Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:x-icloud-hme; b=JMt2ybXhN5uTWXiz1nHWe+idW5JktQMNDj7WwdMrB9eQF7B4CXzzIpS1uvz1Y8pmICmu8Mn49tcG9meU74dAQ2689Ytjfl/CAZMySA4NKKcnVrGGW1zcJMpnpZGDuJB1LeSX9IYQyDLONcv+IucFBA5q+2PaIGWaVJRkpCuaOQkqefcHlXeD99iyV7WXSBEmfi9xupKgDHuo3YRkw8cnSBePGx+5IWL9z6ZHifEj4dFg1h/iCKTWCGRA/7/U5tE8Sj0qvpidUidiMrIx6Q3pJ+X3bKo3+0mrmK9tA9RxnVPNYM9bM+Pz6wWhRJ/aGgRCbkQU9hyuV+yFnf8aWngi1A==
mail-alias-created-date: 1621344842221
Received: from localhost (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-5 (Postfix) with ESMTPSA id ED7E1300E20B;
	Mon, 14 Dec 2026 12:21:48 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 15:21:46 +0300
Message-Id: <DNKG9WB2AG2G.4FAQY23R786F@verdict.gg>
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
From: "Vladimir Vdovin" <deliran@verdict.gg>
To: "Vladimir Vdovin" <deliran@verdict.gg>, "David Hildenbrand (Arm)"
 <david@kernel.org>
Cc: <akpm@linux-foundation.org>, <chengming.zhou@linux.dev>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <pedrodemargomes@gmail.com>, <xu.xin16@zte.com.cn>
X-Mailer: aerc 0.22.0
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
 <20261210101704.54507-1-deliran@verdict.gg>
 <7ea683d8-7286-4c68-9184-34cff78dc0ed@kernel.org>
 <DNH2J5HH2W1C.19FNPFNCNRBBJ@verdict.gg>
In-Reply-To: <DNH2J5HH2W1C.19FNPFNCNRBBJ@verdict.gg>
X-Proofpoint-GUID: q0nR6-iepaixDnqhLMDpDS8SbjIUEuul
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX6jqr9ehIH+kl
 h289wV5+/imvaoh0K1M7/3sA2KXlDiaWEVlB8vK/yxIE2DVQuLbr57ZO90Hfjyt10JA3dkivXLW
 dbBeblJBjAVGRk/ThBGBecFd0k//4fYsZpNy/MJdi1RLOWTayIAU0bCimsEycLqnA+/FAnFq04K
 75Hh96wGD3BXvPaXYZAO2DmU8MUFgBLHI81fsrp+QSR5pRAQ8MrRBbXJNJogFoev1mt4HvfPs2Y
 7wlz0TLc4QxeCXYjSTZYmd+7Z4gbXiBC3HFWHuWDLoMAeKjHvpgouW9Jrahz4cgTK7/DjogQuQa
 dXJoJrpsZqHx0Rx2QAPKQb9ruliSw2RrqPz83lZpi0sOtmFMwPhcwD0SCuuVPg=
X-Proofpoint-ORIG-GUID: q0nR6-iepaixDnqhLMDpDS8SbjIUEuul
X-Authority-Info-Out: v=2.4 cv=S4lMU4sP c=1 sm=1 tr=0 ts=6b1fdf5f
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=M9Sav1zvfn_GK7Wt-FcF:22
 a=atr5RPRqmeMRhrVb5FsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX2JmJhPeimZGa
 rUY5sFXXsfaWHX/Yphq6IAeyWNdBVpQld6ynpE8wlyogwYRI55C3L1EmZticRR03+41q3eWz2n1
 ApX2PxffAXtkwCDOVUOg3OOC14oAESE=
X-JNJ: AAAAAAABxsgsM4ihz1g5zGeeICc/qWjNiYcxmcCdyJwVKHAqgysPcKKeLipA+MIIYQOwGx
 FlOeAd9rnseHXfcl7FSpp+FlBYFIjeYFBuuYPZABXX8D1CKdu/kHvfiOVF2/DIHAn5lj/2
 In95kXfGNr5F0r5iMXGDOErTEk/0odRFQMwd24LGXC6EoWJol7KYSbnW5QLz0aPaYEsPSC
 c3GbfU9bqLk7FenV8W24fYbYQMs/ozGrc/KIMtRmJgkFHRZoULe6JDenamRSyyJPky0Jm8
 AaGe+q6/m9UpO+4P7fAZRB/4nzk3oLg80nah5tmu7RGbHFEEVL9jnpUtFTY3kQxohe1X5w
 SaOB55zQmBw5I6A8/02ibp2Mm4HQfdLwDYZeoWKNExMWebP5p7Gc1xgbJkuxZxuXcKiswy
 DXixN6I3k8TPIZuR4Zdxyt7Lvkd0nQpvqz8ZcUow0yem8a8rU+JwXIzhefVTmZYMnuG4WE
 PhlGkxHkqh20zWyq70lWdBLpbgUHZPo6MCfs3s9n4CDGkUG3IrfLyX1mWFOEpx3PAt4N+R
 TiyNnKnwEoMzT0dSMoXYguQKH3t1gOEDze2RyvMHbmC5A9lG7+IqkSR/g7e3fp2ORwNCav
 ini+vJM7cr9ImgiP2qqXQRwjZZmP1pJD8OWEbhjCTU8MuNVqigCZvgpu1t8I8pWac9z9Zi
 dkivnlQ1Db+1UahGxUOxbkGh79SgWlaejEjo0gbaS7EUtEmNN/kDerldgjOVHkjt0kuaF8
 2lbQQ40BpWOT6YwKZ/5Hl2qbiapq0N+u8A/+fQrzEcUvg4IA4+xZLFfZMJxMPfZBmG3gGA
 HxQjrUpxl4NGR3IsxQiB0OaiqSTpDyKS9tzsC8HMjyTRxHEikQ2o9AeAF0UIb4SYaRtSM/
 z48MiFFkba12akMizLf/k0u/r1dld96wE+uoZpPPZFjFzJvp/43sTsOyYXYeDScgzNTO8s
 IE3eLGEgT6u63GBxk4+/5N0Fd+dFd2LOV88MsFPvNxBi0MjViIE+l70LL88ZFQMI68LiGI
 fjgUXKqhkaxndqdj0McdJCMm7X2PetYESwWDKl13Ebg/nxQxcsTW7kVIndfNjr/62XXBOn
 3VH+f82/BgRChjmd6kmKGOUzXn3s3UnthZsniQGfIdkXDS80VcVOW5usR5WXaRHEONB1DE
 FME+pIvZbeO1+4C0xWCPBuzZEfg7wC3bQj5De6OWe8NiD2xQgFDnqXGCwzTC0nXXaTXWCm
 bzIaBGIglkiRdko5bj77zjCp7D3GQqJzQRkBesGpj/xVPFRKop1yCdHSnGs7TjL2pUFx2g
 UF/oQ9
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1DF99C000D
X-Rspam-User:
X-Stat-Signature: x6n3rdoqcufnn6quydc5xc5zhc6dcfxc
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797250912-216988
X-HE-Meta: U2FsdGVkX1+dUGGfoNkQit2mV0q8/MlPSIel+oiJwaMy6lydF1epIskEozZkgbIUhRrokuzIwtKkDWarMysmhhfyrmRqF1lMHPi1Oc7IgV6YzzmqjsBGQi95+zrCnBRlnVP7IqYjSU/QPYER6VOH6SLyAWrjde2lOjk54zPm8tWVnmmxIONOsl4vKHbaEnO6kau+W3DiW27OIuXcp+2XmYGPBDdSkrfR3X5xYcWm7W1Z2jT/SfJUMaWJIv8HanxL8S1PFRsrTnIsF0B9LOxjq8hkiiXgGccI85xCojJJRmt8PPOQYFPvdNtMrgoDpaJnKoKpWZiArChFBG7uy84m9yyQ5FT8kREdmZKrxlnZUgeJB5ef5F4jrQmzkk0EpTi2SAzXeVKFLjsYlAtvh+AG4v9eidSHFkWitRmxE4VxsVaZThbLMM3KHf8StkqbkGjAH5RXAjRSa3JmGyl7fzMo/oDajKQZe8oo6fV1NGt1w5dF+wbkeshK+qpa4/dnttxLkFbyzEYKW/I3WtnDp0utQ28CYQdc5NzXtA3SAFCtdj7W2TUrHpyABnkxiBZoesUlFx6POgpFwnbceLZ5fKeC2djFCIfZSfpFMmRlJTetsJBbsqW59xPmfNUPjlOKL3FCqJXWYeWN/ot3b+uulei/+YVZTGa8qDEwvuwOgWQS4BF0GZmUGf9XxpeQ0pEc4EHnYdnOtbQ+YlDtI6dksexx2EcvZEKsyJbu1XkLWeK5EVYIQ1+7mB5B6t3qG/9ajRNUo0TKiHJBAUS5mQt7aEiS4XEkYUo0Pb8lZgrLM78CpfAy/xWzvFO0/Frdks6Q2yHCnuVd7iasEPWQJwGFa0aNWWT6D76H0503Is8MhehwOUdOAgcK8V6e/y/Cebzhd51EWn4qORBsMtoIgJvLRVpBTX0cdgYbK2dwZSA+aNTwimClZHipJXQKABSkI8l5w8OmT03s3SRAM33P/Ld+Xm+
 ZcQxoleX
 Hcl6579TnKKXe0tLybBRosKunKFu2TI+zOqATAaORGHLXAj17Qog0RTWKNRadVu/riSpnT3IjkD4BQaUjVytN298qdPo3XUUQN02Dkr9Hy283d8wFn3QVQAWsEWfEJB0GytEbPVicQaRkJcmK/8GF0+44njnjwLU//e4uA3m149e0WVsj7qgkI6aC+TcflqJcabR5bwz5DDFGxkPVhb3ommn3OGcGKlErD6nixS1HtHur7zWGSFXeTX+CdZ0WKInf1HymVyW8YoQS4NRiB1Yv221BwKPIH7kj1u5dTjh/tq2cSl3qjjrzsOKPlUS3h0KhlLmgS512rbt5TZseuoJ7uH3YHnx+rzkG6zDhfzReTvhVEqUJlotqFPyTfUhIkvSFKqyiXCL56sEJExoAiSh4kFhoPVrdgHZ7vH8JoX5PNFbWVYTpqzICWUiX6g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David, Pedro,

I also measured ksmd on a busier hypervisor running the RFC. The host
has 128 CPUs and 755 GiB of RAM.

In one hour, ksmd made 210 million page visits and completed six full
scans. That took 400 seconds of CPU time, or about 11% of one CPU. KSM
was already saving about 33 GiB when the measurement started.

Thanks,
Vladimir

