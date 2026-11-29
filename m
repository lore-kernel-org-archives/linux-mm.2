Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 794EA606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ws6eneVt
Received: by kanga.kvack.org (Postfix)
	id 462AC6B05BD; Sat, 28 Nov 2026 23:04:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 413A46B05BE; Sat, 28 Nov 2026 23:04:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3050F6B05BF; Sat, 28 Nov 2026 23:04:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EE8FE6B05BD
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:04:48 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 604DC1A076E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:04:48 +0000 (UTC)
X-FDA: 85486815456.27.726F9C6
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9389540003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:04:46 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ws6eneVt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795925086;
	b=5nwYnDu+sNbkJeF1JO4kEWTpXX8oBic0U42Fa3iRLVkowgHmtg0Kcd2YJ1NWKYa1MBHmyv
	1lVaHthr/TI5NQM4+qWfO4vSyUgQqlfXG0gsJNWT2Kipr+pjr1679BUWY9+SB5Ik+1KgtF
	jpBDwUPf6LrQQVtWklABYVpUibXAQhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795925086;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AdGADLrZa7SPtJ/linVLlumVHlByOnewl0yu3xJQxKY=;
	b=piBQ555Z2crPR/467mIYInAJ8D09k3r/Nh/Ungjsrl43YwbcmeL3/Cen7qeyaQR66g0gu+
	F/f24zAKjghKZQiZZJ0dOHSTpNxlLVPPziNK9dLcl5/IzFPVLnfDl9OkdJnOt7aGmherBf
	Nm5PI/5cMbOu3Bj16Wgz6DZPOTSkaQI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ws6eneVt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9212a5a66f8so76614206d6.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795925086; x=1796529886; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AdGADLrZa7SPtJ/linVLlumVHlByOnewl0yu3xJQxKY=;
        b=Ws6eneVtH9ALcY3VJk9boQdQxENDdJR5JXvpE5oy0iRD0Ldiz4puAnmxylJPO9niN+
         8UTNQyp5iLFoMJr8+5jodF2dIzyfJEq+wMlrV8zYasWv0KVR4+C9DgaktjcmWaSUmXCB
         UKEZsqSDCJ4nExO5EpIsuhBpZjw/X6X2uxAtmdmK90O3u8xkwJSTJ0ioxHluNgBRbvCO
         VeLxvJbH2so1D1hKtaOWRucbFaIWgV4bcj9pVgWsKmkVOzYdpz+UbshOpNB+86KlkWML
         /8yLlYLo2YBFZmF7jZlegp4zrLP5eeT704Oc+s7pTFX8UP98e9r7+LlTSx2sccdhC2nN
         igvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795925086; x=1796529886;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdGADLrZa7SPtJ/linVLlumVHlByOnewl0yu3xJQxKY=;
        b=Oskxw8IByo5Kvym4j+33pqGeogbWnjg8e6Dz1VJd7B1kvR/eIlsx2vUldadyMAlH76
         gfbXDjdIclo9e7qAKTlQMbb9zWQyx87aZcIlpXbDWDmF+Mxbnitc8TWPiVkNhHi3t/rS
         qT169VPzuC8ZI4iNin4DL6h9Vb2hg7S9eFAov8M1ru8oedGHmhajw2qy2/4ZOxB9XZZp
         lFi3TuJ1vOUmWIthJWkNmo3AYLDMtQFocJvoprW6rco+qY7LgoyVipYUAj1scBXaxHrc
         CIIdiLmFVt9oIqA56G8fMaJBPXsyIKhllVY1owrYPX+NVlFf02x4m7U2cvE6od+pyM0f
         DW8g==
X-Forwarded-Encrypted: i=1; AL+hErE3orxrE8mz7uSkvSILpWrrYAYqk2hsLDAG0CcPBQAX2gtalusm3XzCBeYSXS00t9GuBdDu7zhI5w==@kvack.org
X-Gm-Message-State: APuU4Z8lcVnV/0bLUjBLfjUOQ/+ufM0uGt53GyVmp3D9w/rTZsqZA2kT
	yHRWO1QijvXchy+n9KXV5s2KjD1YRpw9HArdjRdQhZ9tkvpVCIH5uErj
X-Gm-Gg: AZFdTZekhNtxJ4RFfMAnOlNgCgiXjiz1N+bQqSCT/v9QRlukLshuySJygo4rQSLKpS8
	Hmd77TzJ6VjqBh0ucU+ZtbHyT/bzVp7fI4BY8QI2xbY1KgEF9Octv2yqiRDEsnIRyYH7hI51+06
	QeBdSm/IlomIms6Q3qu9JNUzW9HPx6L7soKMPCkgVP3JXPsv3C2Skf8lNDSIPPmEtSoVmwi+dQc
	tnyvHuvHTlrTqUmvg1odcvjAWpKdM0bs/MUtme5I8L2NRsDyE9uB2P/AN2WFSrdPSc6qJA/Obwf
	jKQjtCnAJ5uBVtWd7si5EgVIrVtywQ1a0WFsqnVE/14BwAm9VIC5Geyhqrr6VvCfbdk4jVeiG2o
	e9X+G4ZLB6RpCCYwsOljhF+Jv4ILh0A3dO4vjmXF7JotNimGyWIPCsnmyX9owcjnrbKs3HuMv7k
	r7gBCvt2KU8VDS20iWuHFsoSH0BTupSxFMkpTtl9bgj44dHpj1JHVK1x4HdAcI5KxWlyyMypThC
	/3z3GYzfJLhYDg9Up5ZKxWFjjfWp9htT1qbjFktNZLxvA9AO/RKvuQ3rHN9+g30oJq8c1I5j+1y
	kGpxaCaJW51WRupa0PJMT0ei/PFPmljTz2zNJFJhhkOEysa0jbYdeIeMFIwCIVC7Kg/YtZgX+Lq
	wqBtm
X-Received: by 2002:ac8:5f50:0:b0:54f:783a:f8d2 with SMTP id d75a77b69052e-55d76aafd80mr567846611cf.62.1795925085686;
        Sat, 28 Nov 2026 20:04:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788506b0sm244175651cf.17.2026.11.28.20.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:04:45 -0800 (PST)
Date: Sun, 29 Nov 2026 07:04:43 +0300
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
Message-ID: <20261129040100.retract.37139-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9389540003
X-Rspam-User:
X-Stat-Signature: s88airf7ujn41nnxnpcf6tw949jofbnp
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795925086-819311
X-HE-Meta: U2FsdGVkX1/zMmKBGlDBNbYOYq01ZUN7rceay/ZXGKPFWxbxTGKsBEfruXZo+bFHaIb2AhVxCHYD4fF+xG4cZpUILUMosS2ETi0hzhXjWn7+/qbRG4Bw4aiHFgMUkuRjBIKrX60jui6XfBhb08p+3XXvRDd4E7czxp1xhyY8Tmkb35uHXqT2d8sIjBkYMgNa5EA3c0WmV89bbYBQwQ9zObWUpbr+J+VmcYasC6yDDxVD+cCKManMu92MN2zSISs3TCam1lTbGJT7GVtSqJQ4HJqCioTuaRI0VnvKWTR14qaV0Xx7HHGPgxLx2PyC8RTBkIElrb1JvlXAPBWjWnDo9z/hLiTmSsSrFz6GU+nt5m8khKQKnY3erOLafVFklifJFWlA3vxdepwWi6F/xdtgHlGvIaNPphV0kQEV5e50AwaleIspOMbnQNZtgqjPPw0Cuiozgxrux1OKtlXPQ7X5z61Hk6fpPPA3BRaNC4pkGqm4AdWOzmK2F0225rbqWi+DIjL3R/+PKdlaLay/ximmere9UVvYMFttgZ2/rjKZA4onAspRfztu8wG9skQnQekCkQIrxrBfoNxze71rk01RBCsb6vcSZ3HTFhyTdG/1asefn6SBnurT8aIWW/5kjXzICKMZL1H58/XJ50L0gnNlIBnMAqHXKKUDn+KWVmWlk+bVS7iZJVtGqWKbJJuqq7cwZNrckdb4QvwGid2dQGloZqtRvDiD/dWazCxqu0JVZNBSCDoaAkGpaIt9ksw4EAC5Q7Ab07zeB0YdIycdSZx+Wnm7j/JsefVmGzM8aLV56lJipbG01CpaDO0KkM+klETXaYrfMr69XhMl3NgL+aSY+Rr0aw1Diw0fpkjBgy/kedytEw9Y8L8qa0sadULBDrFGl6P9UIFtR1dACdwuHPUcs43Wnox2LHdgDdMCT/2c4UFs57xQB201S2Al233qbrZdbt5Uaaevdm75zLhymIJ
 dbRW8TGx
 OwtWC33mtBKbSTm3rpXV13tCjs80y3bvWKEGSS8oML+4qUNAcr+h4/wszaZ4g4GuB6da8sWvE7pG668iKkTHz1XaB3vOdvOwwoY3qYyxkaAOTlO8roJrJNiu46OWsDRrukjiJMeBh9VgeM8drTfkOIRDkAa93kfemDLk5c7f6n5A4UL3b4uR8T5ZSn0M1SjKSVyplLODdbPwakFGvCWl5kZMnOs4VwAF1bqVWZGnqr0q+Pfi0rLfQt0Oo47bgwrzTMH1/O75lKIrHI7um+DS6aqceTUFdSeQE8HBBCVwIGMJqsKtOQnjtHd0/YAh19U2E9kwWrKY+zrFTp5hHNCQtOoA5AF4jI91UGaXYlHEwX/5aJtU5HltFii/PrGrjJWdGeG03U6aUsDPjMNDN8rzVJ+650wW9nMe234ResRzRKev8RXhEe84rSOsxtv89oxZl8m4yTRF0GuDWXaWVQ02GbuiyxcdkRvkMrDU+FvHsTKUrQrS9gB44Ah+/H75iIISW+xQV3akRXtg6X/sac+jDIwRpBfrBjpB9KIpB0DeMpYSue0vAHrT6E81DrTQGoFUrFEPJeI0nE25z84RKE1eioDE8po9XBPR4VGjEYgxlBQuhp1wRjSJSPHvy3FEwdRQ5u/ZWIulwFancNztxWnkCu6vfTrqGF4yPvu/2mUs+mSnzdAhqEs30RpYS4MMihQJS26Y5LaoKhFl1Tn96h3XrpM9Ik3AP3qW4xEImvnybLbRpAqF/Yvr7Id3YTUq9MPXDbfp2NLruek8f9QplMRWZy6Y/jSnMSjGAtapc3nHdrgjhIKko/WL/YmIgkkxDjfTYVilsK4zlgXM6NsbjfhvB4p41Lw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry for the duplicate: this series was sent twice by mistake. The copy
that starts at <20261129040025.37113-1-ndokutovich@gmail.com> is the one to
look at; this thread is identical and can be ignored.

