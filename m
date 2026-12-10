Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D968606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kR9gWSxJ
Received: by kanga.kvack.org (Postfix)
	id 9EEBC6B092E; Thu, 10 Dec 2026 13:46:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99FCC6B092F; Thu, 10 Dec 2026 13:46:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8670A6B0930; Thu, 10 Dec 2026 13:46:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 266D76B092E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:46:08 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C2BDC1A07AE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:46:07 +0000 (UTC)
X-FDA: 85528953174.15.4477A25
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	by imf19.hostedemail.com (Postfix) with ESMTP id D1AD01A000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:46:05 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kR9gWSxJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of miguel.ojeda.sandonis@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=miguel.ojeda.sandonis@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796928365;
	b=u9xffDNJov550qfQR09FC1gqUrIcmfgjIYZMsTFccdMMBmHHZLBXqQtlyszCJIR9tT0YJ4
	CMnUAhvxrVfBJ2gi390Ym3LeOOQEhs4l57ZhLcN17kBG1iI+ln6PzRFiMHR9lCRLtwvmmy
	SLhaE7eNRRLeF4vT6IbhYrfGsomsiz4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796928365;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
	b=45/eoLHSHTJ0lNhMj3ktIuOI7XB5ohSNcpzO30sJYTMp8P1FcTmDYlsLS9ZZXXWvY3FCsd
	AQHR6Vhiw0WcS9+1E4PxrTscSMoGBiDAdBqPkH8QjbppvfIxrqFUlAfy0DgylD3PlEFCK2
	odv98wpf7fYM7T65d7WctnElWxfEFHM=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kR9gWSxJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of miguel.ojeda.sandonis@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=miguel.ojeda.sandonis@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b02a46b889so150281fa.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:46:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796928364; cv=none;
        d=google.com; s=arc-20260327;
        b=NZlH7CG8LlSz9DyiPD1ebtDSTwau/DQ3SKl73cmuhNCU7QA4q8rY5C94LY2izUwdpA
         pQClw+gF7xEW/q86rIxNB5e/JX5Mp6GRE49dinC3bW5EfbHj7qgbVX0bEBa8nYGAp2Ke
         2ikbJoX5ayFBS5NXHCfhnZXau//dr6bDiQJ6QxzVFjgRjXCCL4m3Bw+k3tSZyc9kD0ve
         ze+xt0raPIEtt3VjyGIbATRYK6lq0tZmMdOAlNFggo3SbCgCXVC5fERqN4H54OBBMooR
         6GRpUrO9lFBByZ2w9aigiNTIJIPt4b94TN0NxiZ1CUtDSH+p0mwZbHsN+fjrlrKQw5Gi
         LioQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        fh=mnOTm6HqVTZaRAIidtDfdK4klzQiFJRpWUMbt466h60=;
        b=rPfB/6FaRv7fz9HkAGbrEa/o0Z1qYlHQNDWyYGeal0KElwtAUCEOSmIzBLrDs1+y21
         9eiYbubBh5wzCkP/SuvlCZYCUE+FDv4sK7fDRR9MX19xC2qUwQWlOZ0w1L2Cg8I00vG1
         UNg5WXA/k9UkZa18CJyer8g1MCIQwtAr2z+5/ddnaoUaNmFm3ohoNHFIuKlnFXrjP32R
         Dv/Ui0kvXryOS8z1iX09S/82hwXct9NtWw2M9xDDVf66KCK8mypmCH2MpFjpUheQUCCJ
         hXjbyjhz9sPoeKHJGeHaOl84tos0uG4+dS03wEC7VGm55kDRDmZ9WeWtCDA7oORDsozr
         RCGg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928364; x=1797533164; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=kR9gWSxJhvgsolValOXBJiqAof+EC13W1NQ5gkADj6q3IQEMBJ6m1v9BEj6cR8YANo
         Y/MPTKJvAdFQXki/8d9a8Z+sztt/myWDz9HcWXWZDby637Lokr1jhQdg6ne6yPHRIooW
         GVZnPVBsjH/VLSMSNUdioovtfeRpAwNaHp4rUy4aot3D6cMWUbWY0PRjHFaKc1tezlpx
         0I6m1XBPMETYDT5DfXD3W+aC7tryrJ5ogp8xpDmvGyfO8C4RgTw4kAMKxc0CFLQe+xok
         SZFqjiRMYv4GOxgOBDmLpaoouOSe+8+Z2m1cYxzsADQXLZ6VSh/ACjiKAeDKC+xYBWD3
         MLiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928364; x=1797533164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=Nk85h331/8BxMQKgXkNUTzUdkx3nZYX2vyc/83mk1q3BGQZTSpUvFBpxfFUPuVOwnT
         vmmMjEFqEC8DNQcIhKVUJ+XVjAKEUmW+T2fna9A/jI1eKE+VECItbWxNATSc8WO6M88L
         JI1jWrca7zGztivZvJFWrI6bpCljz3ssszZy2XZl8D2IJsQmodHgDQTuR3o9IX9XFKk3
         ryvogWHbHXj5CZ55gBN2BdILz3n8t+t6ALz76EdlCMwECMSJYu6FubfR4hSoky1fkrTG
         uEVNdoKOz7ddhjlTLVvRAkMQh6sXFwQPv43/mmx1LXTIbP+q614HtbueJUBLuCwoRkqI
         JKhg==
X-Forwarded-Encrypted: i=1; AL+hErE8/+JHKZy5Zw9maQSRLnuznlvKGI0WZc/A505vVwFltxtb3Fb17tMHLwLM2hr1BsqmcJf8LUUYEA==@kvack.org
X-Gm-Message-State: AB4q+uGM3eehnZeXQ2HQJPD87/LV8Nl0Zvxlpxxjbf4zc+LVhVCdxCnh
	AL1Y/y44mv2ot7Z7CfZMK459ocWfNR94kOLuz4QxyHvf3iajrdgZuCJb6zQAu2xyn1bMZEWJmBG
	tPr7t7ldQm8pvh837hQTkNTuQLFd53Sw=
X-Gm-Gg: AZFdTZcql8z1MASxg7nl1qnZ9YkukY1B4jRI5qXbO4hHOmySYY8D52j0SHuKcmROekS
	TtqBDS6flgJlCGbw84jms5OhrAFr+HOauH9xMdT2i1GhEhmZUlWi505ePRevihvPZkBFqcl23Lu
	ZWSJkUbw45DNDaeLe/1WvAS2hn7Vx/1N3d5FlcPNXxG8xBr2QedDQdsOynMaNBdf2DlPwB6sCv/
	gNnU7EilKDg6AJ85DAu19z0IiA7f2yKF6+PefntESX46dMy4QaygyI+Tf7PP8IA/xM0EpBcSH0y
	ADCNwC+hB2L47c3J1owAuQgPboxyJfWvMKgkde0l5tNOCgNGAXqRGkFrw+EngBP2DKh5BPpVkd7
	sG1S2erp7gU7S8yvLMYfA3AXMAsdN/EKzqazXrgtnShDAIkQTh7iIIS0smiaeGfk8BTb7Tm7OUv
	UjcOSAjy1+77V0nlI4K5m7b74WJ358grlj9JLpmNHI5cuKsvWADsha87ZYSQ9LfFkRl0uKsEmiS
	34SFFMeWeLf2/RXtVga5yjNvbHAS8j0bzbQpX2inK4trfrq+70cOkvekxE5HMNq3eixh0LkNQ+m
	BDnqrbIknudffeMCdx4=
X-Received: by 2002:a05:6512:3b8e:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c5053f26c8mr52998e87.0.1796928363753; Thu, 10 Dec 2026
 10:46:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210154611.2648364-1-xinmengs@nvidia.com> <20261210154611.2648364-2-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-2-xinmengs@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 19:45:50 +0100
X-Gm-Features: Aa3M54qYQaq2gP2n-WcIzAl5VspcRjUbmP50TBPONy0ijr34lCF2lHLHply2TY4
Message-ID: <CANiq72=pQOHrTYdXFPA7DE57LJiTUL_wd=-uL9vx9_pE8ASVKw@mail.gmail.com>
Subject: Re: [PATCH v6 1/7] rust: uaccess: support bounded forward buffer traversal
To: Simon Song <xinmengs@nvidia.com>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
	linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
	yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
	airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
	boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, 
	smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, 
	aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, 
	linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com, 
	boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
	dri-devel@lists.freedesktop.org, peter@colberg.org, 
	"Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D1AD01A000B
X-Stat-Signature: xsjqsumytwsdf5fprrboidxedrrj7thq
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796928365-774890
X-HE-Meta: U2FsdGVkX180RVYqNrwR9Gf2eUVLN0DDT4f3Yuwg5PPIqOCENRMyyZ/6rwlbPzMN5R+852BK19s9OecRilh5rI98sF4V3sb43RfgeBUwvsCq6rqhEyTknRkkfsd7+/JkCQBni2VPMdnZLgMhWtfJvRJ6d7tQu0WXX9RdU1TYotWywnKTrwP7Xl9Ws4vjsFfjDuD9dhQI6rfDMvc0xsnnD/lBVIcczA3I9MbSE0KA5bbQ/xYLD2nApdKtxJ4GBVOU8iZTvc+I+0KXL/nc3iPSHtu93jsjx2NiIcW1bgkSKDFziy15UMQvTR1MUHsbr8vbumhQplJLsz+LjWs1nPaW7+xEsk3v+0ynzkQxWweL+bdZqm/y6iaGi8x++kU0XzDk6EAc8u1KpWleWxkZrPR5mu5U4fUo1wQxJKmCcsClu4hvkv+A+g3un+rvRCfsCj5m3/lfyDmYshfG2vgCd/set/ECeL2ihKteVucRRU8pw5tpdKRTLRx7fk/QUrvdi+ZT5Yzl7TvaD2bT2FXSNKBzLa+lj7Qa5+y36Zz1/Q3LHxoQQb87OlE6MHW+QWqnTtbT6K6q4XWAu+3ugqvjxhgRvfc0FMmPWIFQE68OiVjnGqoNkgrNYn6DzO9zFSP2Ek8klcx6/kRE0RuF1ePP5yoRby7BtheVb9t+e+8evxc6uHkXX9134c0ltn9JHViBJ2etlE8iG51dqU/7/6XfUvU+SmVbqweV7gSjhUWceHNf6P4z0WJR4qSajF0lhEfBh+BJQuxEZjaOnHaJ5mVECPrvw7QOywlN+NhXZUZprZ7kf3Qq5iFEaXPhCYH+Sxw9NzoAt93ZY6j2Q230PsDPUPP79oq1IDkIOzF2JNr5y7Q0li1U/CntWLDjgqBOC6p80lii1qnejSxOBEuaRTjVdVPRFQMiIdoXJuaUmdLSlFt1Bc8E2rIA8pmI+z0Uz8/VQqg/GiaufuIBfAzA54KlNc+
 SWM8WSJw
 vSFekevEi1WEG6HDECD6PZk/orOqBvUUIVSm11JcqgshIUD4KEaNdpt1Cw2rp2XAQEUAKHvmlM5/PtVYNmhQsIDIQPup5ifJL477uNCTPeUjwyg5CVYBX11XFTTjn8gL7ieMa/weghLHkXhUDMuVx1JM4Zicjq2bMDNQQBN/eU4iXIS2uh6DwFfjdD9uyuH1Lng4tlvLFFPThaM7quvCYWXI1/t6X1rvxWhSicLAV94Rrqhj/ybEopb4wTznIJqC2ZfZPXv3WgsvUXSjAKcNtqWUVV0itsnHDHVzf+r7vgdUZpT+/9iAGqgdWRFhljTsT5tOegWRiwx3fbZaiF08nMpA9ocltHddct2PvWLnBK+qabAn4GYxPk9wIXovLOpI38cFFK/UrCiDckv28PjUjhnFhHWSjQCJegUjQn1pjjYrrM3wPaCEkRdiT7daWbnAVq1jm4YhIlBcpxXXdqk86iEqTbB/sdBplS7gxfO4Prxidn4Cu3hzWgV34Qo8t7jFE7TEZJEZ+8R5N0iN35NhUnoxhrJopLc2LIijtlEMtA251HVCqMy3+osjdzrsTE08RELDrSciYfQzerBRITfEod6ehSBqlgldNMFShkeJ4FpKu7kZSkRJZScFCc3fPjr0rIcWFvjRl1TEGQLsjYS/P0fCngUVwbQPXOYanoH/IAiVYF/LS5zTJG6FLwF9+tnbGt5GIpWZLcyuCJhM9EBkVe1A+Dv7701cqz9NjMu5dY5xB9JmFbx7lZkvkgS448HDdHM+qjmrMMU13o8y0/0EWr66xUo2B8MgfAXpsatTHYsIedOk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 4:47=E2=80=AFPM Simon Song <xinmengs@nvidia.com> wr=
ote:
>
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Since they are public now, extending the documentation a bit could be
useful here, i.e. for which cases one would use them (and/or an
example) and what to look out.

But that can be added later:

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel

