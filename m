Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36F15606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=h3XCBmjY;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=h3XCBmjY
Received: by kanga.kvack.org (Postfix)
	id 191036B05CA; Tue,  8 Dec 2026 01:38:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 142916B05CB; Tue,  8 Dec 2026 01:38:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0307E6B05CC; Tue,  8 Dec 2026 01:38:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CAF7A6B05CA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:38:18 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5F374A0B23
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:38:18 +0000 (UTC)
X-FDA: 85519861476.16.C4B7DC0
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf01.hostedemail.com (Postfix) with ESMTP id E651A40008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:38:15 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=suse.com header.s=susede1 header.b=h3XCBmjY;
	dkim=pass header.d=suse.com header.s=susede1 header.b=h3XCBmjY;
	spf=pass (imf01.hostedemail.com: domain of jgross@suse.com designates 195.135.223.131 as permitted sender) smtp.mailfrom=jgross@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711896;
	b=TICD3qx8Ih0GCHv2Mcuk2A073WLpA2a4uD4rpIamo7TMBkyAJZSPQJ4zTyZKnGa5oirWmz
	nuuEI3B+gbvgEMYVKDLT5NXyb8QRxJjGJTdWdBEDRa/TOct1PZlyaJGEBHBUZ60eWPIdsa
	aDI1e8uvZRW9z5jg9UbpdLRY1Xiqwhw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711896;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FFEfjPgSSssYKHJW8bD/Giwj2kjJRNVpAj3dqwEdXgI=;
	b=sUpwupXnfefPJmX6IJMsHRB0PAS3CM47ZNzGNkT4M/HndiE8pZEZHF/mpkK2QmkOvf9rlD
	Kme+8bWml6n1NYbzZ6CFRv4bdzbrGetBSHZQjErDQN9VTswzGUZstE2klbEkAB8zYJ8kzU
	GPksk6lxNKV8YKYS2WKjADTQkpef2JA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=suse.com header.s=susede1 header.b=h3XCBmjY;
	dkim=pass header.d=suse.com header.s=susede1 header.b=h3XCBmjY;
	spf=pass (imf01.hostedemail.com: domain of jgross@suse.com designates 195.135.223.131 as permitted sender) smtp.mailfrom=jgross@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 66B8A203C4;
	Tue,  8 Dec 2026 06:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796711894; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=FFEfjPgSSssYKHJW8bD/Giwj2kjJRNVpAj3dqwEdXgI=;
	b=h3XCBmjYBHUF+O9k9oV0FO7OMeGqv+nTCxRH3haaOwO4MGMoMV5ifvfXwEOlASpRbRg3cr
	/RWDLdj8F2cBh4luJ4i3X/nfxZ/5mHdCVedS3WaLlB3w5plewKDfYjX4slz/bb/TVY317J
	obCbcNjZyworcnpDxIZ6TSzdnhobaE4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796711894; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=FFEfjPgSSssYKHJW8bD/Giwj2kjJRNVpAj3dqwEdXgI=;
	b=h3XCBmjYBHUF+O9k9oV0FO7OMeGqv+nTCxRH3haaOwO4MGMoMV5ifvfXwEOlASpRbRg3cr
	/RWDLdj8F2cBh4luJ4i3X/nfxZ/5mHdCVedS3WaLlB3w5plewKDfYjX4slz/bb/TVY317J
	obCbcNjZyworcnpDxIZ6TSzdnhobaE4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AEC7B134C6;
	Tue,  8 Dec 2026 06:38:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UFEKINWlF2ubMQAAD6G6ig
	(envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 06:38:13 +0000
Message-ID: <18791d80-5c1c-484e-a5c4-cc8e761cdc92@suse.com>
Date: Tue, 8 Dec 2026 07:38:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/4] xen/grant-table: reject compound pages in
 xen_page_foreign
To: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
 <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org,
 Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
 <20261208034431.2106799-3-songmuchun@bytedance.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261208034431.2106799-3-songmuchun@bytedance.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------qrPR9eQC0CnrNu4ZKppe3fv9"
X-Spam-Score: -9.79
X-Spam-Level: 
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E651A40008
X-Stat-Signature: sigpn9sgscxo4m433gyy8f4r3shyorm8
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796711895-527140
X-HE-Meta: U2FsdGVkX1/aR1/NgYeFzERih3cW8yqUZU7iYqVPV4bEOBwAyt7b5ZDksz8ISqzeRggXhHX+Cbrc5Tzw4rN5e0PYO0zCNqpGeWY9bh5cq14zVUFrXfceDFo2AeA7EmcTgrdn7A5wNYDiq+L5/lleFB0sdQx4KSGRnfryvn58V25WUsJEV0x/C82c5J8md+JmNCmtxiXb6XfKk43yitXE+6suqMCjI11O+GT1cjC3gXy2DtAPko9MCrGbCNE/16qDreQbyd1em2ik9YzHRbJc5Y4BVqFJTKZ0pn3fhtcucl8QeLIawLwaY2lyWB9OVAkLZcx6gYP3TFR0/Hh7Q3MxqIdLotuOjvZZ00O/d2fjeaqvoQ0Uc+zdrN3Y9Wnn3IEBsdBiYlDFHaMeVbbg6aXuWs87wW1ytPWJtmIcZWHv6vPSQacKqF6o9Uc3itViwlkCt5Jvw/ZVUOuy6Uy/C+EcqI8fxdZ76wbw3r4oclLMq6qDYd8URng1R2TlqnviGkQh56f5ELlkcJD5KXVC9J7gwGWcdTo3KH8Qec3ttNtPTg8RBfdRfjgJ0Qo3+ZLvBEL5B+xtugopAADxl3yYW9cALvo7aZy0Rc9DRo+p4XMkgOJPHgC/3UG2Tz97QzVnyUg0A/I9GfnemT7bafO+Je/iyPRd99WGPLRrT4hLMvLGJx9/XplCY5LJl7iM4e/zaL34FBX0U1BOXaSUnphs8WxcR8x3mD+WtbzNunMVqNm5xdGtJGkRcYbvxkbptZ3drFgqW+MTrU13F4RSkxWQUOEMjNxzQ/Y3wsjRFzqAHOXOm7wfzPJg9hvq+TeoeH2Bo7ZPPOvOUWvtXeFLTjfAh7Z3J8mmJObVLVTpyXnr1howT8/W/Au4h5ITneKX2Fjc5B4RZgypHP/zoAFkg+vhoM9f74I2y9btJl9oLP/QcmA/JDjjbMnFfFTkhQwTrWjYy8szp03hrAoyGf+9owl9rZF
 sSMM/yPj
 mPM4RhBxB+JEwGuxDECvll59rotqnZtPpLaM/OAcY1WujBa258JskptoRMMUBFmeuM5UZSKtoVNY29WcZ+NkGP6qCMYUU4mYoU49ahVSRYplUdZ2p1fduYtM5ozQLpMpSxJx46BTBjwD66l00HezpZwkEtRrDS6MMhBhx3DlhOHFFqqpajXNAlgc3lbCHrmnwuAJ88u3Lumt4bf+QsEwkTL5HxBtUnmn+Ebt0uWxDsSP/TfwxHv1HqpM1z4oyuJT0Zg/d3twWearedH9b1k0FPg/PMpNgLctbCHBLdnnY4tmsg1RxLjbD9OvnafaVX/vu+FkZHIyhYg8IXthly+pjcQvWKnAEiTEhjnYwIjTll2gqbPH6/8I8/SUj9VU7pu78ExYyGfYTzfNR6QNX5EhumUGaN7bIHD0mMrpsxC03n0cAAPuurfFGioZK9aOIB6n8vVRxw+3zIhUBXY8R+QUi/cS2YAHEDnk1FhmB0YMEmpfbLdjsDjrIKn4nPcr3sCI6EM5jkwTmlPWbX6uyLHIY9JKXCYRWemrrcz56DI4ZW/8fWwKPgH5BD7uQZXNI+oLfekrMC6cj3FT7e9k/QKVtSrlA0dD3RTnw4ywQrwp8+AJ4gc0HFw5nfTKQXn2TmppgxTXQsh7rufPussbgIj6kdU5Ji9Niz7IhDPSSuYS7v+Y756wPl5ORSrUs/tHrKaQ7O15pr8n+7qn73XwGAu8cXpg/RgH1xO/wcTot+42AHZls256sGCudn/yrLpwuh6S/l9WMsi6UoZAKsRHtLMEZ8sCEBUHUPKOjzXFxstHf0DgYcoR2ehW0BacU4FO32x9DSIfY5X1jiSIlp5letmkBTEsdcQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------qrPR9eQC0CnrNu4ZKppe3fv9
Content-Type: multipart/mixed; boundary="------------B1zqFPYRInR0vUyedQyXeLRa";
 protected-headers="v1"; hp="clear"
Message-ID: <18791d80-5c1c-484e-a5c4-cc8e761cdc92@suse.com>
Date: Tue, 8 Dec 2026 07:38:13 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/4] xen/grant-table: reject compound pages in
 xen_page_foreign
To: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
 <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org,
 Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
 <20261208034431.2106799-3-songmuchun@bytedance.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261208034431.2106799-3-songmuchun@bytedance.com>

--------------B1zqFPYRInR0vUyedQyXeLRa
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDguMTIuMjYgMDQ6NDQsIE11Y2h1biBTb25nIHdyb3RlOg0KPiBQR19mb3JlaWduIGlz
IG9ubHkgbWVhbmluZ2Z1bCBmb3Igbm9uLWNvbXBvdW5kIHBhZ2VzLCBidXQgaXRzIHRlc3QN
Cj4gYWNjZXNzb3IgcmVhZHMgdGhlIGFsaWFzZWQgb3duZXIgYml0IHdpdGhvdXQgZW5mb3Jj
aW5nIHRoYXQgY29uc3RyYWludC4NCj4gDQo+IE1ha2UgeGVuX3BhZ2VfZm9yZWlnbigpIHJl
amVjdCBjb21wb3VuZCBwYWdlcyBiZWZvcmUgaW50ZXJwcmV0aW5nDQo+IHBhZ2UtPnByaXZh
dGUgYXMgZ3JhbnQgbWV0YWRhdGEuIEdlbnVpbmUgZ3JhbnQtbWFwcGVkIGZvcmVpZ24gcGFn
ZXMgYXJlDQo+IGJhc2UgcGFnZXMsIHNvIHRoaXMgcHJlc2VydmVzIHZhbGlkIHVzZXMgYW5k
IGFsbG93cyBQR19vd25lcl9wcml2XzEgdG8gYmUNCj4gcmV1c2VkIHNhZmVseSBmb3IgY29t
cG91bmQtcGFnZSBzdGF0ZS4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IE11Y2h1biBTb25nIDxz
b25nbXVjaHVuQGJ5dGVkYW5jZS5jb20+DQpBY2tlZC1ieTogSnVlcmdlbiBHcm9zcyA8amdy
b3NzQHN1c2UuY29tPg0KDQoNCkp1ZXJnZW4NCg==

--------------B1zqFPYRInR0vUyedQyXeLRa--

--------------qrPR9eQC0CnrNu4ZKppe3fv9
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsXpdUFAwAAAAAACgkQsN6d1ii/Ey+L
kwf+N2DDlJCKluqMNRXOc5/VNS1WvcrDC8XhwGURSq5/7dOpyzLugCZYDe2OP9DIv4rVV1WGK6qI
noGq7WbwPb9NE0pScoXvn7roo/6jqxiidsnFWo59Ppl4VUbVN+Khlk3B5HwYdvdqvYK5wjIW7TXa
kPnmCsJfpmrdLvtO6bjT6zsoWK17PXh5uQV2lzQV/mNDtpIHNO1QBwwM0eHfwTDZ+H7Xu+NVR12V
dKw3eHJ6f2M1EugFD0Eg2+oQ+/uKLoaoHtci9ATJz1huk9R3+6Fav66oM1NzZuB/X0k6q8B9DiN7
aLmBySQeuB89iTXfs3+yCoGxIUZSRpjJmzYYIFOqsA==
=tbWz
-----END PGP SIGNATURE-----

--------------qrPR9eQC0CnrNu4ZKppe3fv9--

