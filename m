Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F07E606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ke5AMp7C
Received: by kanga.kvack.org (Postfix)
	id A8E936B00EF; Mon,  7 Dec 2026 21:23:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3FC46B05B0; Mon,  7 Dec 2026 21:23:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92FE46B05B3; Mon,  7 Dec 2026 21:23:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 629C96B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:23:42 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7F0EEA8875
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:23:41 +0000 (UTC)
X-FDA: 85519219842.21.DE26A36
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6FDF21C0002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:23:39 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ke5AMp7C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796696619;
	b=ldYd00b7BubqbY87KdqYIHP5YegMtSzmHPwaEu7IjRmLYvsVix/sFHQ9+3nFAlmGvKk7/q
	5R0yJu2fqZBV8UsvMPvksZpeuj6yiLnhVldXK2cfK1pV1zLMfbX/dFfqkh9XhhoJMAld9t
	5/s2L/nkDIdo1EN6WKFTYD61pesDh2U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796696619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
	b=aRiMk9CPEvSDQuBs2sZ7Fgly371K8vYtbuRf188vYkCkN2ovV2yPjnHiTN43RgYtIlQqlH
	6UGHwW9sOfFkNL6PzntnetCx9BMUIVlTs9mt0ZG33nL/Ykw0Wqty0S/yNsm0Ao2vAIeYk5
	mM3pdJJPEaEJ77ziWY3yMSza/OtwFmk=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ke5AMp7C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d30c054dfso43386281cf.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:23:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796696618; cv=none;
        d=google.com; s=arc-20260327;
        b=qRMTOnYTjtdg/iE2/BB1xb7s19aSc3jq6H+7a+Z+Msseruvp6HfpeXzVfWm32PH5f/
         Q8kI47FRhuNMub33Gb7l5COk/PCLShOorhcwCoCobEfyYJPRGeYTf2aSmWYjGP/6Kx1Z
         L+GR3Net6msnL73WjfHTcs6A4cOoeu5PeP4tAUpdvKcTrQ+M00ivQ9lMGnDZ3JX9DMb0
         7O3SB5anCU34Z0Inm2LFUbMtA1L+HOmeTWLswzhLiXrtHVVtfIvr8knWyYhydfVLaHzN
         +PlUpLackfkq/SjD9r1NqWK5zBDA5ilcJNmsUtlNLy1hPYCBxdNa9LBDT7jAPvAkSpmi
         ZxUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
        fh=4lLoFmnrGE33DUhhCjqIdLQHSOA104Dq1vr238AC3y0=;
        b=Uld9BJbSzZ3ZjeG4Q0078XZUge8cJ/9yqsNiVxTg1J7DYSowZPc9VuUp6omZ/DcRcL
         GQcWklSW/Y85HbW1LTqgzciuxnKsUPc6JXgURmMFy6rK4Ra5WVadf2GbISLUiY0CqfqT
         uyeNcXgNFCww9gQibggEDkqVqDzmJY1vtQLhdBcADz9jLjJA0vNBAESi1sLjXQy/Svgs
         yBdheqI1naf2aGO67Xkkk3J+xVGfooW5WpJLY2oU9Rgs1Gv8g3ff8s/i/0jAUAHeWlwD
         LS8n04EHTWocxUzcKnV4WCqyDBvLGugegpuMsCRFbx8ncMCGltnrb1syr2OsW53s3kNF
         fMgw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696618; x=1797301418; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
        b=ke5AMp7CvQaLwvRkNXXys8NciMtADOeo1kqPaI0f1SYmMcqhpnf/+horYiFMB5uluR
         BM/wV438rJQ/VyZgp/zW3siLWd6Lyn7QYTPtK3+29EVJ5QaZTz8LsPEqMx/87NE0y7Li
         Z9sTak55/ZLBO6klYBNCCoK6U7dttV2RALo44s+znUSVOydlUzFeI6EPihBM/5kujHp6
         bCWwklRlZO+o82UCrilFMKxZGpPvwIqpuRL7pw0Di0WGYodUFVN83tfRECprtc6drbm4
         bfb4IEf73wCKpt9KZ/ZztyAQPs8+2iQKxl2AvxOso1NenX0lPFKtGiwx9rbW1LCFVGlU
         eLHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696618; x=1797301418;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rq8JP1qDES7j1BN0Xazv+ggQsaylktX1FR9oNujX4DY=;
        b=aH4HR8k4JWVuoXzAYnrZasBLu/jIRFPZqoZfgaABLQDdCiwBs2UD7zSBlE2KnomHGH
         P6DcbFiCtWiPL7zU8eIbtSq9wg3yEffyDV6ier+TrneXn//EFw58aN6Tn/f1b2PKShZ9
         luVZMrS5BGswFFW9k81CZ1ZHF9qRJm8OvEMzRlQ4foFbTqAvlglMNg0pEfhRdC2GY9RB
         +uOoKm1EzBmNIzQlocpVRYuuxgKz2BUAZOY2/khsQW7iS4o8nIeDXEr6fQGV66z6k4nE
         jshiY+KcyZzM69wQC2rJaYRIZyruDyTqkbgwbyFjYLDoYMTWJXL5o33Ss54SNtNU6BiJ
         0LYA==
X-Forwarded-Encrypted: i=1; AL+hErFUoM9XljZdy6UERWDtYRQNlLbMVCmto8YpJaGchEFmfIny+yOdKdoBg4HOAcTbsnrbi/rjXOy8rw==@kvack.org
X-Gm-Message-State: APuU4Z8gLCkqm0qYoKm3L05FovgdVIJJ9Q+u/4YVQWTqbpRIY+b7e3Dj
	gk0qsmKz7O1NtNDvhOI8n7i6qpFumOWiII3jEX2dYIKa8MDuw7R5LrAQ/D/+ZcOqZz4Ar3Y2MFA
	qfPDpo/dLXLP2D/zLTobdruznlKEyWNk=
X-Gm-Gg: AZFdTZexvmdKuAAQ1dXB0fyFBLTe485NokOomSuZrEb6k1qfxaf3Ym61ZYjnHXzis7r
	9PEJgmAjBUuqL5jTU16tJdTs2D5iuZmNwCW4KRoDLS2ad7Y0Piv9b0mf8Xl7oLbeWEhxEzL5iHE
	ThXVDLn8I7MXQI41iPMxFqPL2CkBPF3/htqJcS0xhOHnnTNPC16KBJjT0zfFBPCCoewKDLJVCNW
	Ds73KRS4T76HXAGY2Ca9DdUo/5aSbiukxcnuZmpAQk4i9/03o82eFWlKhSOcFpYi1vm3Bw6NcOA
	4AsxsIhcvgXcI2g8hNFN59HyNc+NTnTPUrXbbSDGBBIDg6wqIijm+vqByOAKvAbcaqIsfTk6CBy
	vH6JM8DGmPekpfqdZqQrVzUb3T6F89+0SUAUU+cUbfvQvMMko8B6WKfXU6LY=
X-Received: by 2002:ac8:6110:0:b0:535:20cf:96a5 with SMTP id
 d75a77b69052e-55e385a4137mr188586551cf.7.1796696618587; Mon, 07 Dec 2026
 18:23:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:23:38 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:22:45 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 18:20:56 -0800
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 18:20:37 -0800
In-Reply-To: <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
 <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
From: Lian Wang <lianux.mm@gmail.com>
Date: Mon, 7 Dec 2026 18:23:38 -0800
X-Gm-Features: Aa3M54q-NmvMGaOgt5X75S1j86f16FbZs1wLLZkqlZ_RAxMD4pGjuoNvf3Ho9T4
Message-ID: <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: iwa4jpi8jr7c33o4dkn58aidq393s5w3
X-Rspamd-Queue-Id: 6FDF21C0002
X-HE-Tag: 1796696619-276000
X-HE-Meta: U2FsdGVkX1809h/uQQ79isTtdU1jFhetBaMpuhvAfmXK/5+6887P6D6YkMduMmWbQBsWPDedm4560220BSCSrffu7TFrR2rhbd8ZvY2VJKmE61vX9sfMefNAviwDIh7DDs/sH+VEgyJ9O8/JnpgJhpj9JR816XAUc43GDzTZ9dYL7gnOGWY3kvuPBR02IV0ifoVnzknsO1itTrxaeT2MX6E1WL86y7DAEf+U87yTwBSTzK28yBXVNOTl64l1lSApRO0AAadHLT0LgrzX6zzLBDS37yuSNc8ev+TkiXo0Nqkh3ah3AF3S9SOqVh+fojgD519RQHNpvhkPtDMm2liOSpAZZtSHrONfs8Qnua38euDEMgMJp5J/uwekZ/nKsVAn4KXq30eVeSoyQLafIhL4VF11iXogHAYab9voS5Io4oCslsRSdepLXwMRdvdYyRkZwAnuh3agFVtLCSAUUks+Vko88DnMBm9lrXA96eZvQbk4zI8jaYYi+7lnWdRP89gbAu6etNU7krWAN8hiI9r+gCQstJxC7eWKw1KGuhXCKxYS/U+97YN5vWYP6+Un3Doh/WM5vdviFuF5xzHstagRI+xBwyhbT5sJTjIoB6I35CvjSperAHJlFLlY7/eK3DljTVfcL0ofliGxrrD/LdU9vNSH0qnc8dIVgR3U11IVbwS4VDHlUapPv4FJvRnbQNY33OykYeBkPZW3yxl8IVBa9z8NQO+wNYODKiTPgDRAPePivU7NsxJoHZ9HjK2LzmmoNyqwMupPOveeYOrSoxeiEHJyyRV+l6sKXVI3nnfxYU3Mn8vtLdUWdMLWTHGKt+e2VQ1LZj1FrdAYydVGXIMnHlCqonwS+uGIsQEYVoRf9Yd43p3elNi0qZ8HlwcA0cjwVsiA+oGTgKeJ7bVXgkf/wCfa16K043toPrXQ2BfQUEdmGqOIlOGmVOioC5rLfUEog07IuFZ/62WHLAX3ylL
 IReq1Bbu
 HqXtO0UANYNYsgOiK2cXNhJnfZWmbNoRM1YsJFKIsYl+5j3QwAi54xDAU1es6AlQsM57cSK1PgSxEVfMgXVgOszzvuiyD4/JVUoVtQpJN8+5EoS9XdtAAXSvN69aQj1dCuky1oJKA1kEWkCDMVCz8amdW64lGKObRONhFYkf1exCxh1al1KIiaSRiLFHTXj6w4IXAosy1amY6Hk661MSeAh+sCb8lMuzo2cxMyIIQPqcEpZPJ+/u8lh857Q0Z4s2CXVU+/+JaGcevOLd42Vcg9ovBDTZFjqHqJzXBgEvoAxsqNmPx2g24o7XOQuZ3BC+a/gLJthVEWheWDHQeKuFtcJRD9FWNyQ5KrbVeffn9/+sk3gnQhmY7AompStQKivR6D22xRsLg/FaNqEGXyu14E/zuLDbPhV18eCcasFFUhjDYocbEIUvWGSOuz0ZBdqll2rhNJtF16pSXNPMLKX3omMbfwNgTETZWki64Ss9u2bFcmGpl+JYr8AQJjTQGXnoMKA3YIXRJaDm3+SQokUstLLWry9eVakDn3lgEqcHZF9TVXgjc41GHOJTHRMpuqR2bB5vbe5J5ePlG51SStFcPVfyum4Be+5YAcwTFBB9lA6jvzcgeG3PrrKRKnAmd9Q7JEXBrKaJPFQZsqfi+sFuhucHYN4X01snHoQCeFy7Lw+d7R4K8MK1d75r6COxw0a+9A1Q9VMIqRNwGSwpTATu1O4X5zIkB4J6vUqhyoK3CnPmmyutHjPmExCteoAzGPaOM8GqP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

> Thank you for the interest. I will include a free memory watermark
> policy in the next version of the series.

Thanks for picking this up. I'd like to work with you on the design and
implementation of the watermark policy as the series evolves. One part
I can take on is how to keep a proactive OOM within the chosen batch
cgroup if the selected task exits or moves. If that fits what you have
in mind, I can sketch an approach on the list and work with you on the
follow-up patches.

I can also write a selftest for those cases and try the policy with our
mix of batch and latency-sensitive workloads.

Thanks,
Lian Wang

