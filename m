Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E47BE606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dvbyxSJ3
Received: by kanga.kvack.org (Postfix)
	id E00ED6B06D6; Wed,  9 Dec 2026 23:50:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD8956B06D7; Wed,  9 Dec 2026 23:50:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CEEC96B06D8; Wed,  9 Dec 2026 23:50:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A77006B06D6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:50:07 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 13329160634
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:07 +0000 (UTC)
X-FDA: 85526846454.09.2388F56
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	by imf24.hostedemail.com (Postfix) with ESMTP id 38663180003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:05 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=dvbyxSJ3;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878205;
	b=q0W8RQ2LVgCpxJAFQSZ58Q001F5S0oppEFKLRsO2WFbEAr5CjrDzgqSw4+3S7xoTxsu+cW
	XN8E9gjjncTHyUSjBngj/0Po4ug8K/aFLDpYR7WiNMwIb0CdhgC5fGjeHKEfcxNO6CJAr8
	worTBX66yWywzfqSN6JzJRJh85lzyQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878205;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=KSfOaOXODjWPcjujRJ1Nkgx8IP+EOuL15XbGCfy1VqzSZcbV0/E4XAXaLABvVrRZPkEfSH
	ymlgfv8PehAXHfCpZoU8hSuz6YGdxwUDWQ/t+juCIHZWw5++n/OTTxwAh9ehTGEzcrfOmj
	iliWe55D3ttfhFHlChrh2ResBllZCVE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=dvbyxSJ3;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67dabd38cdfso1747217d50.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878204; x=1797483004; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=dvbyxSJ3ZfnJ2YQ2QgRsxy0HMs5j3wcdKN9/Gs54JJeoN4c/NHg5zeEpKY0/0tAeyg
         ssIDorwDgMSRQa7xZhA6+sAAPZBVgbZTaD1/rnj87r000F/T0neWmdKb9ZSuGOtYvkNw
         YzfCDcAx8AmEMZ1l8Bde9DWEX57KtI9bk7nxM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878204; x=1797483004;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=SiCufYWMCrgFinjzcO211b4bk/wazMUQYPAL0gjk/3RhEa6j/OAGouDRAM1sZzcXlu
         AylOsb4TUjXZgmlLwnM01wBsg3etDYtmb7VfDGT2a0t4JgDRjstQ9PId9VXq0OoK2eGH
         1yVINfgO3p/yk9agU6yofmSaJvvcRCdUzYQmlTF0NfR+EzVmTNsGb2h0mCrRZfEDEz0z
         5WkiXxto88QLQEoYL7h3aZGibqlfu4VT8W8DO3ihC+sZtSRLMpD+vNgbpvzr8dQDglrG
         ZhjYgAjNopXa+aBge0Dyg41TA9Gtff70/Jsh5e8E1b3xLoGzk7BwfbeEuph4emjiwjZW
         0Dqw==
X-Gm-Message-State: APuU4Z93mz0xOs0w8CZH2SHOI/Uhgc8VmiEom+Y7yqvBTh5vNF73tvCC
	VOsN3fvdmndY/D+bEzuKEOIv/qyu/bvfERrL7X4iCoNBaf/rrW8NEI2+Vt0gzdLn/Dw=
X-Gm-Gg: AZFdTZd6to/FGXQ/GAnFyHreNldbkwuqjBNoZ+jvOvzHd4ngkTTsEDBA7jz6F+nNVuF
	xf6I4EUkJvrdhIM8XFstu5jY/AAbo06m1QO/AXEtksKl0bXQIMAuimOT7T82OiQpuCVB4WoeWyK
	tzJx4GLU2SJapDZL/QY0xh9yICSRB0LNqVyOT4f5OZPAFPMLfslT0/aAxG4OlMmM3BQVwFPWsdx
	sV6iY+olJH+YHEak8bAZ/Awp8RJRv9IVbuVRVc3UELhkQaNVLTEeagzsx84JkxiP6KwZPmMDDZe
	xf8on9jxRJou82+F0se0+D3Q4zNC90hMqUrg/EOX3d8nom5btBRiGPThNgouXRbWKNpKsFCibqb
	uBY01/Vt+Vrd0EO7vSRSFSHo5/dw/L/RYH5xIsgbg6P3PCoHhlZR56PXhX5nefVTUyCJXebrmK6
	swb+PdK2E9D/VO2dICq1TL9RqGsVBuB9m1NkK8pVL9TzL6UukqZXN4nY/uwFav/iPmIUkesBNIx
	XyJTTQ9TlkRwLENTztgctL9uCLdPmwyxE9YYfDunFGmxGymkXOKIp9tvy4bBugtj/G8e31JQO+R
	PjCOLbCxKkTRqpv+7ADi6qnd1bJHZYoJvL52+wTdjiW16SW0Ga6bCwFSKg+87r1MvvRh98tOMdZ
	C4OLQr4tSdrfJGYzWv3e3TnYcEEvMf9KlQzJgB9Be9k2MQtEU203H/a4MLgLAWy6N4k/+CDYQda
	z/lIpysEk8XpOzQmx0Ge1HcZei6l3RH6+Nauw2kzMGfzobvwp0/cLX9e8DQJovqVxP9p9QuoJVC
	0/E57FNBD96qCS827w=
X-Received: by 2002:a05:690e:12cc:b0:67d:d80e:bde with SMTP id 956f58d0204a3-6802d926cc5mr2720447d50.8.1796878204285;
        Wed, 09 Dec 2026 20:50:04 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6b2fsm2394234d50.5.2026.12.09.20.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:02 -0800 (PST)
Date: Wed, 09 Dec 2026 23:49:59 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v6 1/8] mm: support promotion-only NUMA hinting scans
In-Reply-To: <20261210022805.3519876-2-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-2-gourry@gourry.net>
Message-ID: <axovd5bA__C--qxO@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: jyoktkhc7kwcp56b7kr7yhmnssdi6zcz
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 38663180003
X-HE-Tag: 1796878205-507093
X-HE-Meta: U2FsdGVkX19N/T/ZXTSCuCT43vChPJ/o8vJ2gTqnDx8HsQ0hCwaAUD5S34BfHtzJX0gZAgFd65t5avhzXn7ZxqjZgD7EWq6cmeAi2aAPJmv0RnoeT+Hz/X4PL41yCoM4cV+CJkIUhHBKVghpLqyJauye+TvvIGbskxkN6yx6FXdbt6zBVN5Awo9AkpbrABU5yyVyKJq5Qr0wxtTwPmPMvn4GFFw0eKRqV7iyZ5HiZYNazpWgYgU+QQjwCimZlp+2HBh0fi8lVEKYgKRzFuWCd3+S8iqHYmF6il7b/VSLjitwwjqI5eS3wWfZ8ajSCdxEyDLbxpI3Ug5XT0I7EgolBX19iRdVagsp4gEfq7wGZwCeXW/hr/StEqyPcSobGI+ZqOiNKJ0URxdz/RHOTyQgxTDDpI0ocsKQztKUGhzSeZLg6yNVqlpXRdzSLBiEkBRBvPgpsUUmvVzbZE21ZbiWh1yN6lAi4LE8IBRbPd4YpeJDqZsuOR+dmh93r1X98ZLmmAd5wciplwgxSmUIZLDcbEwBhhuDMtwTsG8mZL1wJZc6uZhmpCSfF034lk6RUZhVu60PfNU19+RlsKM4z92/V7sUr6LY2YddXcxV/GYmKIoYgndbXm4kFT+FV7SGHrtQ3BPYk3nYA+CgoTUZ1wpbKnaLJtWQ81IN0pJx5SwVEdseC6Ayf4p0jXFiHmLe6eUOa4m0EITYS/RfaQTmYS/4UJcb4R4Ri6ezAJp5E4L9xh6EqTTzh//aMmyxaWFuX4TaDAGh/G+wgMbxYam/6rdQ392fuWdUXrgEtMYq4KlAUmFrjJzaSdKzupTCr3f5vcNo3HyfUZtBwupeCPD8f2mrSfIRl7nfdEAQElqOyvyTaAOoxiXuJkfrYkQBtogrdXd6CrChqlQT1tXRnzC4fxggK21hgJv+x2ml3rRXwvFMVrEMGUDOqhwOKAFRu1XVaV4766A063u6RfrW7c8CcKt
 VZMW+7Rj
 c2pvPzKg3ERW8UJGK2Q6D/D5TzZrpp+nsXnGn1WrvC6bwOHX4/FqVJK1dVNlz8joGPeaq63F5d5rsDiqGu4NbogZYkzJBnVBdx4ZqBQ1VlLXiL64q1Vz0UjkkP/92CoQOgfa7KolWzcEbaOxsythhQRI7bh3mXb7IUeW3a8xAZsJjh090t/2MS8S2reUgVUq5Ax+PN9kZ253/zLTG2P2D5llP5Npc0c1u8q1sGSHUAl5eFVcUXiKYKO9Xhf2IQJ3hBovRDm2fnwJC3JLphcqSIRVoj1b8rutCwxU3a0mQWf5udf422UdSnXwspfSRgGdjHhcyYXvN3nSibsLf1PhXGDYlGaFGrfB8T4ptsQIpXHqG4PkLTQ/mKnqa1g7c0vObzm1yh/XdvekfscjUWvTAGq2+atU17Mq2ACyWgpI5dA7J/q4AxrlBD7XNv864MStLlOvb7ljkeIsgG+zBkADBdeuDoUNgwKnW1lYWYqp4ilB2kgv8JigwfTxDZuJ87n7GfqEZ4AeKOzaojAOUCdF0NS6XSoFCAPjGW2RktILyM4y4NOahlx568J2XfdFMkrOFCMs2y+5Pk0k7xjPuQ+BOAyBrW5HzDEXsfjNApSegwmNQpsypg/QL8K/vLijusmnghIX7q7wqhSFdPOSf30VQgYGr8MomUEsK1ly21c3AqF/iskMfEA9bpMdV3We/sWymniCsNg2ezEBV9fUHhhGsVW3TslMV4xlD55U2Rwc+XVENKQjMN8H/e103SByzBGJRLiRMqcEmWZ2d/f1gYf3tCFcA2fyKbZ5pmfi1THokCSEYCxehzWoCSZU62WRbFBXksS93vtWsRsA5LZu/stxaDfg9qg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Chris Down <chris@chrisdown.name>

