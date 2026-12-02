Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A68B4606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSq6OMdN
Received: by kanga.kvack.org (Postfix)
	id C16E86B0631; Wed,  2 Dec 2026 05:00:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC7056B0632; Wed,  2 Dec 2026 05:00:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8F2C6B0672; Wed,  2 Dec 2026 05:00:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7D1076B0631
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:00:56 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0310180233
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:55 +0000 (UTC)
X-FDA: 85498599312.15.D9BD825
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0C0EE100015
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:53 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hSq6OMdN;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of vdonnefort@google.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=vdonnefort@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205654;
	b=dC15AlBiCt7F1hN/lmQFJbkSzDB1l7J+YpX4KPDliAeqh3BBtltZVAMwV4CIKJjLHSRxtZ
	uUUTyOb/vJgBoV10S0oYdAFulJ7NFE+/zWy23s7OCdTbiUtvzy/4z0aVxUqQjnANUlHzsJ
	94ibBMmwWZ8twOKlMqshjHRUmmeY5c0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
	b=LFso87TwwM0RMQ4ltppPhM9/l0J9591E9fXQh4GeOy+YwZ08tOEj3BpyTDVYzNNVvgGG/Z
	UuH+qB3mm/alD1M48bcLg7EDbVLBmjImX3kh3CDQKbeXJO+HRRSVvQI1w9AmbqMC50HcAY
	H+ND0xntDk88kpYg4I/HnZ/bD9CaBw0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=hSq6OMdN;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of vdonnefort@google.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=vdonnefort@google.com
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51d016c75dso832772366b.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 02:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205653; x=1796810453; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=hSq6OMdNp9yU11ypEQY6tpoM9+H/pKnRSRbIV8uNC6c9vybGQG5CDS5XpQLa21AkN4
         iltS8JAXbhkMn3npi8I7FyGhGzBMRKrhkWkZRGysRpcpFhATJJFX0qucxCuG+22vbwiB
         Y7hxz/8nsRzSSZ12lAcY+NNBMtAbXXXrLaz7pA1Yobv6Ox+c/zViJsc16wfQmJmyrTwx
         Pd4yy9Geh0r2m/iKFYyocKNOl12+n3XVIOB4dl+elX4xHxI7+M7umFPt08toOMj8Dfk2
         HiTvScOJ6RUETZaFaJDzS1aiOfC24WfiyodrLD9joWpHjy3/7bxmDB6oW2jo2GTmnqP9
         HsVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205653; x=1796810453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=nFj03lfiThmxa93h71DEYQj6Z9cFFR33Gt740WzEWv2m0gWsvn6pQs88wRmuTP82Kz
         TNHYsO6Myv1S3MfV0CzlfH06T0eDpbJqEoRjU1KgLmbsqM4EPZ8gOJ5VkFvyzlSVZawy
         C0ow6gGWNPLB5+5Q2mmB/HkStM/ifN8fRr7lsTg628kksjK0LTlxsDVyuA7RTeL+jxK4
         BOuCfZ9cLKcNDp2UQ8VDEUyU9q7P/lX+DE166w9nIHUlVjceZ13IG8UDfPVEA7R9FwrT
         43WcvXqBBnK+J7tUWOseGEhCMvoM36DEma1cRE6oyIAdQNn7lTqomGtbVCD4TNTta/l6
         bZsQ==
X-Forwarded-Encrypted: i=1; AL+hErE2dRsgMUKD5FlEfNcylOCz4RTDYmGoXB/7Bx1tHqCwuH3AOovtj0yPV5GCCjFBFfjqE7UEi+kZTw==@kvack.org
X-Gm-Message-State: APuU4Z8fVmRYcvmUBLALWBEGRlEDz9se8/HoR/Wub8+WMFTuTzNcE+23
	wMi4Fy+HrDVhuntPSxfMnimP81bvdTOJ3lUhKmjV03FK2zj0Q1/PBFvLtSoPIldRqQ==
X-Gm-Gg: AZFdTZd/qcD7G+gCU+/NPG+Ckbyc5AGMcVXDHPWP2kOVTTIP7fuWvCDMVthcaw+0Wu+
	5DSQ18bmUHqWUdMRYm7CGYSQ4sCcdz8dWlCI1pkCDPP4/WAF6qtqVAM+AjlipbzgRd0K5Nge0p3
	EossHo2AU2VWa2UQzGZ9WUsWitvHtKM2b+ADQvHTCk0353NZ0c9QmJNfFZb55ndyNyWOcc7wWiv
	ILUDPLWmvEqkArVXmT4bdDkW7YjtoTD46kbgFhvFtK/3/Vv0CGMLnijDPxhviNrlQwL8R3cbOx4
	pr26r+SGtug+SKg15cQlSqw0obE31ggihjIAjpkpgXUCZ3GIkJS72mW4ZdUDxBOLW7qGurkt1HF
	37ShRY99gogwxVYjRpFRYu05qgT7OqdK9pC+cH9eyvSZ+YEd/K6vtdoBvPnVs8WRjsN7YYF4j/7
	2hjBBCJU/FwtWbnfmZogWm+G2aUXzM8bkyCFf9JeAcM1M4cgQrAQHQEasdtgeGfE+KATWMP5gap
	fUP+5Q4Imkza6HvnHqBJI8gZOn4WrTcxNyyZp9p+n/4CjkYmy5JaOFA9hixV4svqH2mmbQ0dOCD
	oB9kyqgqC+oWqbngsA8Ktvsw9s3hx7NKk6qZ3TO+G5P6R15xK45osWePhhP6pI6pfDLxgVyJi8W
	Bqq7HoGt4MeUsEFcFUhYI
X-Received: by 2002:a17:906:da0e:b0:c46:a72:e0c3 with SMTP id a640c23a62f3a-c513a84dd04mr2658000566b.16.1796205651971;
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm692933766b.14.2026.12.02.02.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Date: Wed, 2 Dec 2026 10:00:47 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org,
	ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org,
	danielmentz@google.com, linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org, iommu@lists.linux.dev,
	op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 8/8] optee: Add support for lendable-dma-pool
Message-ID: <aw_sT2Za4HvDFBDc@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <20261111110738.872947-9-vdonnefort@google.com>
 <179578166371.172025.1170602724631713692.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179578166371.172025.1170602724631713692.b4-review@b4>
X-Stat-Signature: 7botdwcr4t7ccs4qdwkp8h51i6nuwjci
X-Rspamd-Queue-Id: 0C0EE100015
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796205653-44054
X-HE-Meta: U2FsdGVkX1+TwKI8zDMcQJ2WGjl2A09FJhXjarYXjYilY+tBHVsyk5Kc/8gVmJLcvq+a7+nItxyLMRw6as9VzGdaUMPLpYhLvuIn0Yh8brCp/Nkh18K2M4jISZhB5QPXKgzx/EIr2uVGBrzUKFR+8q0oL1L+iivg7XDayRjp/HsZNZgi9XbJuUTkD1548jnpz1664NTpqwpejtef67sIomureXc/BQlpJ3sfwD4vGNUrTpvp4wOyorDZuuEXcx0xL2CDAcJDb/mY6ujv8EkaqjKE6NEo7/y67zoesr9rLVOLudaK7cv5IeKMZGX9kQUfvybLPBwYFmSRyzTpsTTg4+meMQ1bXsApgbBd45fzvfSQC8Q7ePhZMy3z6i404UCsV3SOAvKsjbUT1cLQDLEiJe/wGf3jytB2touD5xIYEVO6GIETxLBqtBXPO24rOi1doKsD3Gzb+5X97lb8VI26wO7YtGNOXO9cszvElAi5mnkYcZRmOamOeU/6jRbaCmYQl+OMIe+HGtoH0XiTAODve3zg7ozzmeM9REkZZx04GqR1+gOUtrpgOIZUN/Z8oeenFiNT2EI4VU6lvmeATLhvyvfU+pNngqjdYM75XDbh9hZVFNOe8gJ8FIgRcupozYBXND0NtAEu8kSbTVWeogIyGIe3JI1NXViue+MmDQc9vd0vCpHDSaJDJaSwwoeGbK2lLWEtaTEUX8dOAXJOS1OXnc8YyOm1rEsmisR6JrsgNYhahvZjwrqso34yDYqm3PFE+50UaAiPaxZnB49ajg0jcL59H3b5Y2DD6ef+pyBgPOR7Y3CBuDyNGr8TKiYXDqr2abNiuxhlDKJZO2WZ1h9z8foFtkYk4qHO9f2NkEdx8xspqqhoU93t6lD15cgBiwJqzdNV/eS8ivZ7Kx/0Ugeu+Vg4SByqsty3PBWaSwkb6jRRFUdxnsAOXPB8eQ6Brs9gcR0eeGQKcOC9U3T8WVG
 N3PsOij2
 ScSJWWHEW/K3V7k7pBJMMVIniDYGInXgO+GlH+0JVezw2YHnowmpHCSVGtSrC2nwJj/PEdOTrnEg5gF1RCixr/nPRnlZAhJOHGYXw0UcmZQLMjCmWQwkxdx3yNZiU/cdaKeYpJm/s2+e81Aj0P0GyXUy+1yxXNROKYPSwzfyj01dDOysqQms3xon3LgmPrmB9MJJZM/RS2gywzlBaJeCAJpNwTg/VMwR+oU0Dp1gBqUE3ps/qVaqlxUHi4l3a3cGK7oCRC0sYvYLZHqNU9hlccyhqt+Ob39r/Cr5IaLUKCrIcdmchoy/YsNZjc/Wx/+6qnVAZ6jZ/TJvRArw/dbY8N0OjuNjXQbYf29PFoz+rg8MUUQWyUYjUYkCbOQtxpN5vVGHRvnWoZ8xdMxdut/Mo7bFFVDrMXCsGwJS1Iu70no2sid/9ygnNim9vumdmzdTcc3JSrBWAy/Wj9ra+LLQSfcx4dnMkTpSSZJkqAgSHO5MTZPQAuU6XAPde59u4rzRs4i6zJse9h42xrWBTgCQ8uCosTnavfrkybppXfa97SIp0c2CUFAuOwvhqW0NQQ4fYtMlUZ7/xCkoo52yVL0Xj1JFkTCjPl0Zu31J93nL2GsQ7gsLemuDZEEyv2t66AhwBkDwfMZw5T5UliYU8UTjsNPhtTgR6NhRKcKRR89Qlyv2cSVe4OFeVuT0m9gQ0s3+1XQwpCZh7iGlcWZgu61ptE6DzxbW8/VbqQkyj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > When memory is lent to secure world, fatal CPU speculative reads can
> > still occur while it retains a cacheable mapping. Use the
> > lendable-dma-pool API to unmap pages before lending and restore them
> > upon reclaim.
> > 
> > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> 
> Thanks for all the rework, the OP-TEE changes looks good to me. FWIW:
> 
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>

Thank you for the review, the new approach looks better than what I had in the
v2.

-- 
Vincent

