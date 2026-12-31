Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CBA9606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 18:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhPtmpN5
Received: by kanga.kvack.org (Postfix)
	id 1EAC16B05B3; Thu, 31 Dec 2026 13:54:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 194EA6B05B4; Thu, 31 Dec 2026 13:54:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 035136B05B5; Thu, 31 Dec 2026 13:53:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CE5E96B05B3
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:53:59 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2CCFA160C47
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:53:59 +0000 (UTC)
X-FDA: 85605177798.03.EF1E4F9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 831492000E
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:53:57 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hhPtmpN5;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798743237;
	b=IrWiw6uXtqJo93rwnTij7RuEdeHzLTo787EO13vpWmQyVFnCje/tb6qw1Gv9Bem2AJy5e8
	CK5+8YIyZYoaEorY82GT6bYsOoF7kNULORuwn71iAeSvRxwlqabtId4AoTc5tXzD8cbIYk
	qnkYy4jdQi14QhDPJx9R/mrIahc+/ns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798743237;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wcYwwR+hn3uCtAqOIU/Bd4WoxZi3TSKpQz6CEGGD3Xc=;
	b=HOwt010O5ESpPZ9Mrfg+EFQXl4TQTU9XW2UV8swAhp2azeSxCabTTnwiaQkz1W0gn4rFnp
	+MsQaEbTyBgxFcY/rqPYlh6OxARALbNTQw5V1mPkDkSqvtsCiydQ7Wv8beSTEANpcfQXGU
	CB2vCjIHQ1oXqK6FEXIK633dvYSJpM0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hhPtmpN5;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5AD2E4469C;
	Thu, 31 Dec 2026 18:53:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1D1C1F000C4;
	Thu, 31 Dec 2026 18:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743236;
	bh=wcYwwR+hn3uCtAqOIU/Bd4WoxZi3TSKpQz6CEGGD3Xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hhPtmpN5/pongwT7VjMnvFHHNzo9pbgxKDYw95q1743xQZtG8veZSTHQsJvnk1s08
	 4pDcwNrf3nzKFFXJtj/ehdbHOfP85QyVgtpJvDZYNdibFU1TQPfRzgdefiuGsWy+MR
	 J8xB/jOpJL0Tb/aWF5aSH+cd8wj5CYcfg/veB+VNV/Cl3hJEGuf7VqQrU5J2Q/kTbH
	 vYTSqrKwKmsKkdzK6AnVRvibW8P4jotQ54YGsjFg+546sm/9ypULDgKYxG+LtRV9j/
	 S+/BncWMEQBETqPvWcojqF7LGUgQjnxGpCh1kN43Oi4qXq6zrK0578/I3jlSqLvAqm
	 91Ixfv/YB79OQ==
Message-ID: <sashiko-outbox-294160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] mm/memblock: use get_unaligned() for kho memory
 reservations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261230185325.3308678-3-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-3-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 18:53:55 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 831492000E
X-Rspamd-Server: rspam03
X-Stat-Signature: uz34rsofr635goj4jutysizezf6krk7i
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798743237-732769
X-HE-Meta: U2FsdGVkX1+VroszWF9ZISD24qDVftWRbvsRdYizH2JKyKV5K/4xoGcaftdPyitb8cxkQuule2ecWAxDADWPiGbsl3ReA1v40KsVpGM1PqVCvIcZ3vlY4mzOq9kMURrugA5evpY1ySLIWyudVluNirgtQU37dJ+IFNgX0ii9yXpSFm8AcvxWtTKXzoevc5vFahWMg6Gki2bfR6mYn4RKPpDWaG2tNZCI+rVpbfQUqfrYUr8k48YqZrAqZFUpn54rROZlJ1h+dexmvOVZYKhMqAESwYXoLAd27rZarVIIxYnLXS2qvlFGCjEXi271vmHR1dAE5KO9iy6HmLKoTQ0F5HE639oNb8IRyY8yLeObcen6FLtPCrOA0OaTqgX34OT/SmoAFyh8h1ZEFoT0gJosLLCtBVuQtuCq+UtTD0Z485aoEmbsJCS/IcscUj8Iy1lWP7Wn1qcakLKsIGSfqwxHgpbLQlvwaOWT8gZ9dqcWRokvD4krNWM6rCzhew7tAOEQgeICL6hRlvpIcwHWAcgHs3S3RNxsbNtpzAoPlpTRnDsUHYoKkK+3lbD8dE5UP6Hn/lwhGNT10Jt91CEGQQUbvAk+MnZlvpFa9+fIDedyqXOeNrseRODUqkXN+ud+qcI4cIfQvk9rGr9Vo1ze3uT/lgi8n8W7kPaAFp2AMmhMlJ43vS15g8vtFiyQbbhQBZ78iudaZ0jJ0KEUrucaNOxTg57lbh0MLHPrbONpm752I/tjpIRwV4J2VI/XBTP6Wy8o2zxkEoeNYRpuf4G/1Yr7NzMXsdFPhjphFNaxmFcNDH1q7SOKWzgLEIa3zQt2VfFMnbpPlDsoU6Wnegc8o98J1Y5KcDcTJZMGfaKXTITikVf0zRZ9LLhBsogWfPAA1bRABCrZ+39ZrMcVRrNtlXwsX2mDwuYApUkJQji39a8XiG19M6nDfNIybTdfaJBa9Rnpm7A9XD9vP8P0t4TKZbn
 Vo26Tk9X
 Gf/v2Y+gMIS7tcfEkJEZaBaLPfUg1hnpJhh0m3irk3cHvcAHfSpemCao2SKx+fpm3TG72aM0h4zwe+P+g0RSTvPlEoB1SO7MFCsg7OI33kWYFb9MHKKnGkwa+cI8uRGEKefgwS4KQ4SZoj+E0aHfDLdwCPAmawj7GHvGM483h3d5xpy7rdkpNy1bomVvvx+IfEYr/IzPwKAQw2orqCDsc+9ZTYkO7n6yvfTiEp1r0V6mtfwbqmZndklc1TDtcsatMMooIgGaLrAeT87Hb0yTnBSAMrTU2i/I2OTwR7NFmngsDP5u/iIZa3y7aKa6vsdgUN+MvSu1cgEGcIBTYEu1bccr24oc/fd9bKWYHqAsORrjFhPxtDIaCo/XIxpGJkSFFZ/1PTFuw106xblf+vVmZic0kvonedfdzUZB15i0XC6kBOAPLJm8AmDQDEOU8sFCuUb9Xp3pqpeMC1kUGm6MdIcPde2FL0vDt9DrWo2IyQYJbF1z1uBOjVXB6MuZzzU5PUzzt281zf01Rc+eXX90pxukjgFyVrZjccFyicc5sWW1v8EuYbvoeb/sE7JnbFrzIOfg8fHd2EmM6BGFa8T3/wgrXD29XMLrweHyWFOkzzuKewDPKQUk5POfxH4v3HPxPAIdEvPH7ymuqHHQr+dYG2Sct2dp84rJ0sAiYVOAQRlxQOoIFgQ5+oLo5dXMQXN4IOmHbG2VaoDyZHRt43Xv+JTpxTkcaUMgFfWKznSjV7/hu/hznsiS+T1u3Tngxxth+67Y3kL1u9SCalG7J/Pa62XnZv8l947pV02+Fl3OT3T+5le6lACmGbpBSxKTKuUtOdzFqmJaztgiJG3dWUcSHoK858I4ZPLBRfX5D7flJs2VcuX/jIJnmvLEZAGVpQVpSmALr4EqTUip+oHixcOEJYOgBJY/CBO8PFTFfHv9faAAgScs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memblock: missing Fixes trailer for reserve_mem_kho_revive()
  bug fix
--

commit 2389556a648115cac4e76891d5fcada9810d9855
Author: Pasha Tatashin <tatashin@kernel.org>

> mm/memblock: use get_unaligned() for kho memory reservations
>
> reserve_mem_kho_revive() reads the start and size of a reservation
> through phys_addr_t pointers. The two FDT properties are only
> four-byte aligned, even when the reserved memory is page aligned.
>
> With CONFIG_UBSAN_ALIGNMENT=3Dy, a kexec with reserve_mem=3D12M:4096:oops
> reports a misaligned load of start. With reserve_mem=3D4M:4096:log the
> shorter node name changes the layout and the load of size is
> misaligned instead.
>
> Read both values with get_unaligned() after checking the property
> lengths. Use the local copies for validation, diagnostics and
> reservation.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes a misaligned-load bug in reserve_mem_kho_revive().  Should
this include:

  Fixes: f99230780211 ("memblock: add KHO support for reserve_mem")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185325.3308=
678-1-tatashin@kernel.org?part=3D2

