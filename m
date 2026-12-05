Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BFFE606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6nHkpmA
Received: by kanga.kvack.org (Postfix)
	id 30DDC6B05B2; Sat,  5 Dec 2026 12:46:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E4C26B05B6; Sat,  5 Dec 2026 12:46:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 222E16B05B9; Sat,  5 Dec 2026 12:46:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A04896B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:46:30 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 38476140633
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:46:30 +0000 (UTC)
X-FDA: 85510658940.17.1C0D085
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2FBA28000F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:46:28 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U6nHkpmA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796492788;
	b=ubuu0mJWGQFbJtg+lEK28Zy0pZgwuWLmRZx9+VuOrxiq8YUR1C2dS/GqMA85zcC/7VlmtL
	fa/eUqR1xIDpSdMMxvBqfgC2N/ESapc2xozBgo8mcDEmNs/VeMd03hGpiAP7i1DWkQHjNy
	JLMBBdpBG0sblaKbc+PJf5BPkN03UHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796492788;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IjnZlV4yT7zKFV/Ah05w/qqn8DUqr05HISrKG/cT8nY=;
	b=m3wyNQRgJUimCTT2KO2OdgfDNZOJRgP8W1NeuMIz8LffShApAwdyii3DjnAX96nhObdK5g
	+LkULHOZCpplBNgmd67mQLa3++G0HqfWypFKmV4Bm51obuiTX1uMuF4klxx71m4AUNSAbW
	9SsTHwzwZk6xTx0hfvLJFYSnzYt3+6U=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U6nHkpmA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1EFBE4525B;
	Sat,  5 Dec 2026 17:46:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813D61F00A10;
	Sat,  5 Dec 2026 17:46:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492787;
	bh=IjnZlV4yT7zKFV/Ah05w/qqn8DUqr05HISrKG/cT8nY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=U6nHkpmA6IZW4dwhYZsTc6N+bi5HBM2rvgRAS6Kfbd4DHM7ZqD2hYzsAQ/BMP3KLa
	 05RlABkNNUrp5RC3O7DbiB//2hGjqRXeQrkDm8o6tg3v7ZB9TgJVC+c0DVhk0kh6W1
	 V2KM/Ww1br9I5Wx2cAykUW7xSPCfzFy4dycGriPTAnDH0loDx7qF0yHCu4xKpKKKLA
	 5i9p1fcTzHN/Y2sMldDzc2ctmSgazvtG2ewFuVGVWrUSFzzF1V75uneOhRYFqx2NOD
	 mwpv8m1BJ4Z0EIZdcs3alGWzZa1xdz5D4LEYeCU4uQgk9hOZUf+bHZ2jPe4z9m3/bU
	 zWN1DKsq8Rg4A==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id D17EB780043;
	Sat,  5 Dec 2026 12:46:25 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 12:46:25 -0500
X-ME-Sender: <xms:8U0Uaw8CAepBb16WwoPWYg4Ui2nHhjg_oYyTTh1MRpTrGFf7eq5WCg>
    <xme:8U0Uazguqk06CUgBa0hyGIQyyD6xmZDd7Tj5Vli-G_Gei6ycXx5TtETdKYzyfm2zn
    NDRTp1K2qtrzDHNLrkvLAh8j4wBUcvlQGd-5txA0g-_Ya4GzSsYiNkJ>
X-ME-Proxy-Cause: dmFkZTG0vwY2b0/ioHEj6u9CHTDsLAySQO+F995SdCvq4T7xafyNX4yclEQ9NloaNPU3Qh
    P9K/dn8XJycuO5hl/ZBSnp+pw/X07pdKe+/1TeAJFJGFDc4VVs4J0UJboR+4qp3N9BQGT2
    e6rn1toy1tx5Xo8rqsu3rlYtH5VOnoR24xjU9feSVXOk3uoK55JAOTCZrZ60CLe+aPAukF
    cQZDLkiCdHKQgOQVyyKi6iRtKzlqLLfENb1w60GTkDgThrk7xT9/8AXvNCnwadUMe+WSmn
    YzUTq7aeVuzqorGwnE0tWjx3/3CN/+deoJggNvb4xBRLTAB3qStpRY2GsQfhCh4/hARit6
    FO54brbauXVF9XPLDJA39u3kuVanuKedmUelVR6c3sO07ms9pq6FSPK2352/+t45nhgK4n
    uCcpyAc9E9CFHoZ7v41ibsVU2C92akDSyArMoSbLNinycXChEngzWyxb+iCIHRB70raFse
    6SpiZiqhOjG8fNrkIC8TCVTQMKuyZhATBahPUnqh6L3f6HCNXYgiOwW3znIgzCo0AUvZQn
    8fAQAcaEG4I2THRWA42paSPhYTVBDGe595kuKcVM4Csn6ZKOdeJU0L8HQEKYOzFGsCalUH
    mBN7PBbziPdy0PpeUkOHdtXBfV6NyIEigN/a7fXZOGYv75GTKTQMjlhHvqRw
X-ME-Proxy: <xmx:8U0Ua35-thEEWBUbHXMORxpgvuBsluCYpmjoxXt_6HnD4k0qiUklpA>
    <xmx:8U0Ua6jKIK6PsoHTNBssknsMWyNsnV9zAZVVDbasbVBX5w_lPLHFjA>
    <xmx:8U0Ua13LIexoRDQGc1OEdv1YFuvtG39tBp2R0lnao_4iZxyCwDsvYA>
    <xmx:8U0UawXx_NiHytSlji8bT5yJh7jYFYrLiZ449JxILFXqD_TE-BcJ4g>
    <xmx:8U0Uay3VwDQN5tvYz_bCoLiMaLd24B8EcLzkwXZy76sAIVW6BU9uaXSx>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 6F364F60088; Sat,  5 Dec 2026 12:46:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 12:46:04 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: "Nickolai Zeldovich" <nickolai@csail.mit.edu>, brauner@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Felix Kuehling" <felix.kuehling@amd.com>,
 amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
 peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
 viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org, hannes@cmpxchg.org,
 mkoutny@suse.com, bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Message-Id: <1796489438.1.353697.0@kernel.org>
In-Reply-To: <axQ02FJTsnV-P6jA@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axQ02FJTsnV-P6jA@redhat.com>
Subject: Re: [PATCH] change next_thread() to use list_next_entry_circular()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: hoagzcshkn1sto7nfu8kjmupqdyxqns4
X-Rspamd-Queue-Id: 2FBA28000F
X-HE-Tag: 1796492788-495591
X-HE-Meta: U2FsdGVkX1+akgoParwIhVSj4grSNZoQvt3k3DOuZzjYz/CfdR7BvXo7LsCRLQBA6Yz3gtoRTL9XikeQuIWwhq+y2SEWj9r2PQSq2PIP58ZtAJtjnHh8ftxDcrSZKoCdhN9G7iP4iSqOjTS27aIpwjyJPMBzaDcax2oqITsXH4HeF0mZY0JklzDvGoIbcpE5gSozPw9aDwwRiuxG+n+TzFBDk/61ObwL2Hfr+p+px/ntOK1SPn7Jxf6TwO3j3YLygMwn8aZCCHgN4UTvpjcGsa95h8JgGM9z+1H2MpgCMJMkKYKCy4trBGRxkEPUmn/sT7htq+H6xjFZx3It06HXzgZDNc/Z9eEWtW6oycai8jDSfd5e0vnr48k8eXUW3HxtS/HU7G9+cLgpj7moI8Am0Og7oFXIBY2715RHlizbKxV5kGeg1MheG3N/KcVA+ufv5FdjXjDKC9dawmdOhT7yrzLdkiOW+MJyMjOu9rN0CeNGWaHIrDB+oZH5BHDV8sMP/JF6MC9PaVHwIHK9rh2A0OCDfcnsHJ8JI3qCfiBOZ0EnJuFla+WRk5bWh3oDH0UDuEBQUHtOtP+oMHwH/xfmBEmvNm0RLD3bx4fhrtF+kiXQnIei5Fec6dZvNk2ii7kovIVFRWHPMTc/ptaxirHqOef440oSBHEBuHjKCYX1z9s1ZpW7kmynJ5XX/VdNyPd0fNPkchcR22DoSIuTcBM9k+coGe6MtKXOz3t6RIFhAC9Os2k939RWXxOkmKaKTh9HfnP+f0YoSQyMzwPNJeNAcF3m9QPvqQM6ng67PrqJhJGwi30U4KDnDEYT133cqOivWbWzEyUr7rZV4+GcEY5JbMOBzZdcYRHLRspAkiOopcHkWn7FS9gZFB+ZkTYJHKvwaOLawkDUEsN2nK5nmke91eUY60uTXC0Um7a4oKba8UxNCMx0dNSZB3BijxdkkzmUB0hQXfbfM0IrSHBEUSX
 pIzPEEdi
 TwEMKuctg+ezYK0BksTo/UDXTEkFgXm51H3J87EeQwHxeyzY+vsZ/FW2zT2XDVzjkWySQoWeETQ/5UXWEJT9Weoyhv3vaeq4lji7Pw7+0ZiT+ULQK8dygeA/1DqVoESJyMMouiRm6GFB21QG6AtJWvr/x41/FyVMUF+DKk4yLNhHu567MR1nlbbaB83lKRZ0Akrnb3B6dYvaOGGFccUOVdIN8JphvMgtvcfX/a2/ziklyszEgUO/469AuYniajQ9VGmnfCz8sUKih6ht0Xt2WunQYMy6noUHHfVCEFDIA8l1zj1gm1Wr/luC6hb7ACwU4TOS2TYd1tAq0PiGWahcFubf2bIdH4AMZfMjSVJop4WEn2tz7+9Ke5fFcyhZx33oND+j/+Oc7Yiww2CUiI4JKwQ/CPthCnv6zDo3dM1bNh7thXsv1ObjdDwkdJ3hUBnEyKaXVUxV1SfSzkyp3gxxE7t0TIAv8+2Af8YqpJLJwR8MXPPmnq3QYvf9TU1OaAZc6wuqR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026, at 10:59 AM, Oleg Nesterov wrote:
> TODO: we actually need an list_next_entry_circular_rcu() which we
> don't have yet.

It looks like we don't need it if check_unsafe_exec() uses for_each_thread(),
like in patch 2 of my series.  With your change, everything else that calls
next_thread() holds siglock or tasklist_lock.

-chris

