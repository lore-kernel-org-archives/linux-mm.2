Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BC86606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlaIbSdV
Received: by kanga.kvack.org (Postfix)
	id 77FAA6B05BA; Mon, 30 Nov 2026 21:13:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 730796B05BB; Mon, 30 Nov 2026 21:13:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66DD56B05BC; Mon, 30 Nov 2026 21:13:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4C0B86B05BA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:13:34 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 24984160D23
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:13:33 +0000 (UTC)
X-FDA: 85493792706.28.D133F66
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8AA2C40009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:13:31 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TlaIbSdV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796091211;
	b=5R2m4pjRN5Jrrdjcumhf0ssme51Wb3oIo1ddMq4wXpoptkIWy+OeTiMl/vQnTojYBrSk9c
	M8f+8cjwjWDFeJYjzTe7RbRZgSYYvXykhPArrCXdyWKR+wzYnHLu8qZFFSpYERaxP9tWrw
	DE71L0K4GfobAv7EOgx5n4egA0NssJY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796091211;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ItX1+vP4eFAYIisvaG/CyRoGrwSlIufEWk1J9BgxwWI=;
	b=TQLlIi66eBFa06NNtWfY2sgQA/RsmH27TsKSfLyCtXrLNEzW/0m7tAo/ODslGX4WGkbQml
	xUyg3X8sVCDOOWsY6ksEgFTY5QGBxT/qND59pNZ+XHt1/HNJgb8SUfblYEPMnA9lCYfN72
	jn50x0ieg3unUxKaUbBXTlC3ShUQvcc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TlaIbSdV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE779618DC;
	Tue,  1 Dec 2026 02:13:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8038E1F000C1;
	Tue,  1 Dec 2026 02:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796091210;
	bh=ItX1+vP4eFAYIisvaG/CyRoGrwSlIufEWk1J9BgxwWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TlaIbSdVZS/kVTx1umxf6irn4o129Vm2egnzCPB+J+J8wIkzp/6UKXTKwD6m3Y9Kp
	 pB/kapYJLybCom31pcTD10ydqMzR2edZA8Lo+g/bJA651/B73tFeDvE1cH4saA2wzU
	 rgJwxSmTNEVdxXJxUTK1Ab3ydULiZ2M8uPnKITBZXbl6McK8fiqr0+rRqHLEviz7Jx
	 IGI4e+DoYMLaGbFI82r6ln56XqFicPalFqYoVSaw9ff5Ngh0gIiSr8WmoW3P0xPrv9
	 J5VjSIXOWNalDaS+EqWV+l8p28GhWGpz0+U3OC4VX8SosPItVngGKauw4KdB6KBdgh
	 jN1o7Y9qmcrVg==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Arijit Desai <arijit.desai@crusoe.ai>
Subject: Re: Wrong example command for auto-tuned DAMON-based proactive reclamation, and solution/workarounds
Date: Mon, 30 Nov 2026 18:13:23 -0800
Message-ID: <20261201021323.121811-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261122202258.161562-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wcizg1zsrem8qhp56kbffxsxasrewci8
X-Rspamd-Queue-Id: 8AA2C40009
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796091211-512187
X-HE-Meta: U2FsdGVkX1+efiHmMjmRXmhmU+ANfDqpF7ZZA/jx5dV31LGffaqrNNNf50KPMimPq673sm6R8qxvfWdOFBGwbexumZTaODjza6qR5m/ZpalnkdejFxVIVniMjvOMaex5Vepkt4KtpqGeOJ65+EwTn5LG5j0boaEylZa7y9ulyTerKdPbzs49abcjvkdElGrHozzKOzcIiqXFv1DeX7T4SUzZAD06LoC8RXZVz4Sr615pENTjqfO1klY4d9o0nE6Hq+oHq/aSK9zpHaYC2ab6poRKtfzXJRzDHVOP4M9waPPBqGEqbrpD4rDdU4hCAXp7vFlJIJ4ZX7/BQFLr1R++f6W8y9SnDSeEHkKNAlFNPvbmXkw59zfqkIlEtf8ze9L2IFeiYzyJEse/rmsR8GXWriyH4bBpLd6YHnEOdkTjCDVVqRNgejXomDxKgchf5EOkudkdIdC8+xF0oa53gJD22TriFaZOR1yHgQ5Tv1bbhSN7mjWgQSQDvrcGTdppzAAQrlFUX8Cw0nOMZQBj02RQl7vySpHCdLrn1LhIlpuVqglkyMganlq50esxb0yyWYlwA5pCSzacBBticJTjCr6te3dDSurRLnf/7NZQdBaO+ZpRDqBk48E0ZXPXOyG5azZHIPZcXPz+vyIZ0CGz5Nhl7C14f92f/eqzitRcTJBp0gbftBbFQH1Yg4LgJeK0RqGyu3OLGmFRVWbYDs+4iUfHU8HVgTc/3gzkbkm/aT8A2dc+hnKUPBwI+cXcWGPgq0BsXlESRO9OFc0FIz9/umLj+4JY4Sc9QXxoiPPGjsX6NJNAdSICvLz0C/shc5Hj2Htc30AZ1TWRvBh7yyFxtlloAOP+HMms4XOQ+MoIiM5LE56ExjJlc7RansyIZEjXAiPsxFFZxOUknM+Ll4aEPDRJf1ixK97TF8456Vb6eIXpId6iCZEEtFSA4nTRHxBCOg5wd+SEG+1xWlk01hL8H2G
 fSDMpzwg
 zIdLZ52TIHU6BR0bUuP+ryaeob753JhKZqzPKs0Grs05WpOpyzeQYCcDhRb5DVwM/DiNwfSEB4znDM9FZuuJWbGMVI/GdrfbAEV0mNQX1TJONjAT59KgL7ieL8mZ/d+bLnxlqBpAEc0Lt5Zeuav9Iy47y0nc5DtNA+j8AJCUKAJuADA1ko5Z6HlMk5cGwsTsYJ1+jBDoF6CxCO9jLHL84tcyWthKxdh52kJdybBwR5zr1H9rC8gxBn3UGXrQcjaX/UI+rki/SYdc3TGFtxO0lzfmq/XQlALC/z7rz3BTKFjL/aeXxlfAmvqyW8Ux+MXnkhNi9dSWoYGAxsQJJCyEObEYAHiWa8CsninHAyB3Irkjv5t7kNWqpSuUEL7ipSM130lRE88SpxUk1nyzDXOAVF9Zlyf/60EzsGqyZQXJCwj3HeQhfS9SSYVy9lQjrU74vcC/stxwojVjcSM9+AyYon+Z9uQokNHb/I0LiIDPPPNfe8FMnWKGHSrhaiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026 12:22:57 -0800 SJ Park <sj@kernel.org> wrote:

> Hello community,
> 
> 
> I suggested wrong way to utilize DAMON for auto-tuned proactive reclamation.
> Let me explain more details and correct way to do that.

Arijit confirmed [1] the suggested solutions and workarounds work on his test
setup.  Please refer to his confirm mail [1] for more details.

[1] https://lore.kernel.org/CAFb32_CXuUi=ntyNqKCS7ZPmqQbayLdHQuFNGgZs=VLxqSHskg@mail.gmail.com


Thanks,
SJ

[...]

