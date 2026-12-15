Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 363A6606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtaHMSVR
Received: by kanga.kvack.org (Postfix)
	id EEB396B05B3; Tue, 15 Dec 2026 09:28:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9B886B05BE; Tue, 15 Dec 2026 09:28:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D89946B05C5; Tue, 15 Dec 2026 09:28:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 65B626B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:28:21 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EE059C08F9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:28:20 +0000 (UTC)
X-FDA: 85546447560.12.61C4B70
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0FBBAA0013
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:28:18 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WtaHMSVR;
	spf=pass (imf15.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=gserdar734@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797344899;
	b=Ga9yRh0xlbrW2k3W2VLN0YbcZGa4GdDFZh+svPPUXqlSVGtQPnqVA5KXX/nymOBaQ/0/5d
	wkcfWWoJsWHfI5TW3gYOjTgfkkYU8SCyo2q+lxcPGQghlwUoGEDaZZuckA/JR+MXywwTzE
	vKQGPjEV1n/rk3FBFCOAGA1VWtaetJ4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344899;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1+La24TIYftPOIY+d8gsyEdRyQezLE1/oBtX4Xe2PZI=;
	b=iMHsecXyCmk5rxRKwbTBxD1MVxGyIZn5dVrhUGAzb5x0m1JwNcV5xLBfAFGRRjpBQvGjgM
	Gl8QKIWjw7xiFbaRWV9+2uNmiCS1GUT5cuyLG4DYSzA4Bu6NXfq4XjESNikzsb6KF3zfgS
	v8+IFVG7hSVRk12cXPm1Pgik3cREsbY=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WtaHMSVR;
	spf=pass (imf15.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=gserdar734@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so476334e87.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:28:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344897; cv=none;
        d=google.com; s=arc-20260327;
        b=nD5iJtIrSeCJn+VDETvcpyZwIcEdFSUEhZmKSCo7LDwWmMIL/FzKOLoDft2yi5pp80
         UICnmZW2MS8Gjgf9a1PxqeusoX9e/GJvDx0GRAI2akAupcw+TjqvP6/hPUmzZeW+0EMk
         JC6nQT2aLxYPbN2C4MGdytclEOzBBOvFrOChnAUAjuMpATypC5w5Oexl00BQGUMbGW7v
         1VpApxqJ2OFXEtrEm4bVV6nbvK/4TRxEhEwc/NLE+QI5gDguIzPGsLsqq8QOP32+6Ba+
         UHx7GefFbgbYA2elbIQIb/o1UHL5pUTncRMAZEWUF/eZ92nNpNzdGpF3lXGcKhnCCtpN
         qmfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1+La24TIYftPOIY+d8gsyEdRyQezLE1/oBtX4Xe2PZI=;
        fh=5QzX4SWlH2hpTIO2rQwPK4cT55tWv++BLGLDXfnxrR4=;
        b=AfjWT6HaJGQOvUc6FQRszFZRjmvmDbnYn9ldoRN0SOWjNSebBEDrR0LCTEYGiZuife
         e1ArA5N9XHh6VM7uY/ZrR3J2QZ1A4BRaSrvVoPDiREPvETETWf3oa/PKJGWN0LyAjVLm
         RsxP2KE3quDyMvmFTXKVvMW9hrddXqu0kwcpmPniODNQmGybcNjgObVjpO7XhIeNrWba
         Kd1lsYepj/2T8yqzdy3eVrJ5t+gGAYJomhJIpUUS4v4i3wTASOjxnugnPw35m2iZNRCL
         J1op1AWy9YuQMuGucjd+chEw8WSALy0x6/M11ZZdQpLFqSrVGwaHA3BGsMouWc6eMbtR
         kGxg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344897; x=1797949697; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+La24TIYftPOIY+d8gsyEdRyQezLE1/oBtX4Xe2PZI=;
        b=WtaHMSVRMshK4l66/oSYbXVvorbFUqO+y+s0weKoIqZPWV8dlBU9TDT1obREDLOe9W
         wGh5J4vCQLxvOmzSA3UUGAdmSy2irZZx6nRXIMZwET2ipVaOAWc0dM1g/xOM+4doZ7bh
         YzyOh0LkPMx8uZDI5OEkjCTPDllxYHJQhi274Ub9fENv8WRzbhs4klrG/mNOE89iPsPL
         gSwTgQ/xfFV12OrOS3nmHlvlBeIsW0ZPQygC5Hpkf5PmYWeEnoXzZK54LtUQ79E5eB/s
         4nSByKoQElfdm8WOkPtOuZxEiSMtF8fx/cU8hpbY/vq9trZuthTnduzTZ5PiUO+j2BAs
         YRzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344897; x=1797949697;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+La24TIYftPOIY+d8gsyEdRyQezLE1/oBtX4Xe2PZI=;
        b=BBdHr3IwSdha8oJ3g66sK5FWCGLcwhU+SCNgrcDFrYtIFunjQ16FZgqUTIWWbB/81a
         TIccaHtkwg6bCxsxAcB39jKUEJZB5qdzd6LrPPcqZPH0er5W1FdAt6jb/m3/l1J5+sG2
         3uPJ40v2J/XG2tVMHHmImGWdQUxUiDeXU2N/UlY/sTIWtBtrlbzlc8A36ejMQ1f4OvRU
         Sc0qIJl4hjtJMI5p34HNv4emGLJPb4zxbBiqD2gVjO3r3YKdIkZ+YEGn+5Sus2QAn1jC
         c4S6/kN9vRhCNpBwu2sUeH3KErP/6X3pKiVKHhu/JiwL0P+xzMAyUPcsaVAuvGdJVrGT
         MemQ==
X-Gm-Message-State: AB4q+uE2VYslyxL64ZUPQKEztZbJRhUTPZewABSdi+H0wrRtuWvuXf+I
	b8rfMGjOKDUAkqSRm+Z3CkC1IsP0y5SZCPCZfU+w7pti88xEW75lOmQ5GwYS+gSJ5pce7neZFff
	xaRGEST7Lij5eeKkpKGtR0VFNhnE4T5o=
X-Gm-Gg: AZFdTZfSG+eLErH3/qdvfFDGcZ5vQzuWjFb2cRA54f0uiSeS0UjYjwmEtt9q7IFmfH7
	g2RS/H6VdWG7nl1OUSZp9hfRLhmg1HEuG4u34USKPKSYzlWsrj943EbekG+Ej3kf1GaG7pM7AJM
	BwZNeBwt+Zawy2mgI3eU8SG8b6/aMMyJex1Ss1Zz88Sn3XiRbrS6lEcETrwFeEBDTwU+RRAVlQh
	kxkHXOXQUJBlIklCRkgMQOGmrUVxp3TWuy4qvJncIZ6PFBqHFmtjLMvCzm1QZ4rhp3A93/0up5s
	xxI/c/KcrHHgpf2VrSE60Opuz5V25oHJnPwzHW9Zeu59YL5Q9AKw9JrBN/LIsqUWrpOLM5yNdKU
	UcDlVR1p7WARHYUyffHaJyHV0ozZll3jTuhWFu6aGG7UCFMp+vB9O5fWMHvU=
X-Received: by 2002:a05:6512:3b93:b0:5c3:a0f1:c37 with SMTP id
 2adb3069b0e04-5c53f096f9emr905338e87.50.1797344896973; Tue, 15 Dec 2026
 06:28:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214151843.292318-1-gserdar734@gmail.com> <49371b6c-60ce-4893-b566-e8bc32031c1b@linux.dev>
In-Reply-To: <49371b6c-60ce-4893-b566-e8bc32031c1b@linux.dev>
From: Serdar Gultekin <gserdar734@gmail.com>
Date: Tue, 15 Dec 2026 17:28:03 +0300
X-Gm-Features: Aa3M54ro9J3AITT6DGDHJxyD-4_6Xb-Cafb_wMHtWrXL2RZ9AvprcPPvDjnzd0w
Message-ID: <CAE6xtyp5Zo8uOPhht4xw=_jh5nYQ1h_qZRUj2-=5HfQJgEyjhA@mail.gmail.com>
Subject: Re: [RFC PATCH] mm/huge_memory: skip huge leaf check at unchanged VMA start
To: Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, akpm@linux-foundation.org, 
	Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, david@kernel.org
Content-Type: multipart/alternative; boundary="0000000000001f80360662acf837"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0FBBAA0013
X-Rspam-User:
X-Stat-Signature: i65w65syy8io1oqfj5e3mx3soq88yy53
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797344898-695973
X-HE-Meta: U2FsdGVkX1+UgNYaJfc+dwg6Zw45+2JjxtC5EhNPPylyADxC/oGH4uqRCMtITs6QNBgCV5WLS0DT2Bi9uZzKa7kJeXf8bzPYgIRR+1iyLSQDPfktOXDaz39XL0aAVbsnqbb/sDuyYY9C0QX2iB+tosg67IGHFCNdTgn6AYHIji47qYILnYsUwO/b+XTQfIeRo8Y8qQNZdWRpzt1osQzC2g0jM771ipNNpoYC+ocAIteNA8oao1mkTCi2oh2S6XSvJae7encoo58iXOmA2acUQ5yiqkOEFz4UpMEZrkq3Tr+0ItUWfhKudhtPU/9roeMoBmTfEl3yTr/FnQIDlbuelKE9WevtHHvlWUOMAKmgQOIGiurDy8tbIe4dH5Iuz1i+mKUjEonPBanxmt4+eYHmse5RTcU4Qsb1wpVLJRg0PmqUgbO4ABWUmw+WblfoLhqm6BY82Zy3tA7TrwOcGQ5kiwfvR9ouZo/030Km5RkT27kIKvaAlaZcOjuGjZshneu9wdPspO7Meyg3IBCTCOCrn0gzeQyJb2YOfDaRB+SuBMuZJYHXVMUwXPYI6Qf/lJAT52RrtM7635imqCgs2pe7ACogRki4j7lKFGJ4wKTFBa2gJnchGNS23hgbhnjtzNf2XYLrYXOxoGHSypWhG6Fwfm3j9Pvb/OVMjPiVTtPZwp7mPMEJd4SNYtoSp/hyRw2IggfxjNj8U26xwxo3Y9kmVkDbpuN+v2mZoCgSagAFFcKkeGwezIs7XkMb8s9ep4oN8U+VyJwPz9mHd8lQ0wJler/0QYPnogRmvTw5eGaMvcfz9g6U7doGUtnfmbv0cKPglyKXuD6cA4zDaO621w+CBHcCs/gP3ln7/klDVCTGC/s/gzaoR8RkxgM7FpsvKr4N7UrslHW3zpl5nJi4yYkCI7FeYErxNPqB0HMM31Egzo60bjns+WnsjJdytD1y4GJVsytdU7JTUwjTVgE27J+
 CMFpRLD0
 Nbt1bF8rBqYIvTeXTe/kaUJk9Mo7tPMm/ezUwuwofiCO53W0bhg9aHOMyEU03XCjcG0nXDGrgG5/gQ2/Ff31cAHE1Ym+yKuouKUhT97jy9IPNYnAIXRhkzKfUcaF5a61kCchqfO6n1vXZ/0Qzfa69YoTFfsedmXVwH1e5HRv55n2MgkemHTy7fF5zyAHFaLjmf21l08+uo3UqFbKZnfGZGNP5O+YUgvAjWer0vLznUlnc0pDnFm4nw7kCGSJ1pj7nzqQbQJzoJg7oItEzTNRyhk7bD7zyc7R+s3T2VlHty2ojoGlhq8q7CNqnSrCWtyHz02Qi2Z1I4tnlKN3nXSEl7OSgPyOMl66cwr0SCRKgIlGg1MlssGuYlbKfnSm3CR0anD5Lm2amlKG+qOznYunBqcQSq87YVmoWvixXagOrvKjjmRrOEdHAcuEKG/8Htf24iulXGp3bKEBJCzz8H2UPTzZckgaCoSoXC6fiEnBi2/aRC3QS5VQuhwbfJ+eAg3ch6LMZ+txMrI9q0CUx486J23f9zU0JVvT2/G9R6ifTAmN2kn9wHqsTRGV6cxDgTozXcH0mVjA/9tUcqSaWkuodUVg1Gwvfaat1yfksivI5wh2TNPxNwVdtYffGmnHIR+1OwChi/DgNjLuQlvlD+W8hp5TXsD+WIWSJMU7LEef2vK1j6+As7whegoQp/SnEnC5GLXlQf4bs8RsNAAlKJ2/w0FAuc4TF7KbEsMMLCgoQS2ONyfs8+d34NHVOrM5KtwkzDeXY+r+qI2tAKZ4UOTHVBI3eD4qSZQm9S9TW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001f80360662acf837
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I will next time :)

Lance Yang <lance.yang@linux.dev>, 15 Ara 2026 Sal, 14:48 tarihinde =C5=9Fu=
nu
yazd=C4=B1:

>
>
> On 2026/12/14 23:18, Offihito wrote:
> [...]
> > Signed-off-by: Offihito <gserdar734@gmail.com>
>
> SoB needs a real name. Please don=E2=80=99t forget next time :D
>

--0000000000001f80360662acf837
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I will next time :)</div><br><div class=3D"gmail_quote gma=
il_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Lance Yang &lt;<a=
 href=3D"mailto:lance.yang@linux.dev">lance.yang@linux.dev</a>&gt;, 15 Ara =
2026 Sal, 14:48 tarihinde =C5=9Funu yazd=C4=B1:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex"><br>
<br>
On 2026/12/14 23:18, Offihito wrote:<br>
[...]<br>
&gt; Signed-off-by: Offihito &lt;<a href=3D"mailto:gserdar734@gmail.com" ta=
rget=3D"_blank">gserdar734@gmail.com</a>&gt;<br>
<br>
SoB needs a real name. Please don=E2=80=99t forget next time :D<br>
</blockquote></div>

--0000000000001f80360662acf837--

